import { Router, Request, Response, NextFunction } from 'express';
import { pool } from '../db';

const router = Router();

// GET /api/scholarship/provinces
router.get('/provinces', async (_req: Request, res: Response, next: NextFunction) => {
  try {
    const { rows } = await pool.query('SELECT id, name FROM province ORDER BY name');
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

// GET /api/scholarship/high-schools?provinceId=2
router.get('/high-schools', async (req: Request, res: Response, next: NextFunction) => {
  try {
    const provinceId = req.query.provinceId ? parseInt(req.query.provinceId as string, 10) : null;
    if (!provinceId) {
      res.status(400).json({ error: 'provinceId is required' });
      return;
    }
    const { rows } = await pool.query(
      'SELECT id, name FROM high_school WHERE province_id = $1 ORDER BY name',
      [provinceId],
    );
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

// GET /api/scholarship/majors  → categories list
router.get('/majors', async (_req: Request, res: Response, next: NextFunction) => {
  try {
    const { rows } = await pool.query('SELECT id, name FROM category ORDER BY name');
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

// POST /api/scholarship/apply
router.post('/apply', async (req: Request, res: Response, next: NextFunction) => {
  const {
    fullName,
    dob,
    cccd,
    email,
    provinceId,
    highSchoolId,
    contactAddress,
    majors, // [{ categoryId, priority }]
  } = req.body as {
    fullName: string;
    dob?: string;
    cccd?: string;
    email?: string;
    provinceId?: number;
    highSchoolId?: number;
    contactAddress?: string;
    majors?: { categoryId: number; priority: number }[];
  };

  if (!fullName) {
    res.status(400).json({ error: 'fullName is required' });
    return;
  }

  const client = await pool.connect();
  try {
    await client.query('BEGIN');

    const { rows } = await client.query(
      `INSERT INTO scholarship_application
         (full_name, dob, cccd, email, province_id, high_school_id, contact_address)
       VALUES ($1,$2,$3,$4,$5,$6,$7)
       RETURNING id`,
      [fullName, dob ?? null, cccd ?? null, email ?? null, provinceId ?? null, highSchoolId ?? null, contactAddress ?? null],
    );

    const appId: number = rows[0].id;

    if (Array.isArray(majors) && majors.length > 0) {
      for (const m of majors) {
        await client.query(
          `INSERT INTO application_major (application_id, category_id, priority)
           VALUES ($1, $2, $3)`,
          [appId, m.categoryId, m.priority],
        );
      }
    }

    await client.query('COMMIT');
    res.status(201).json({ id: appId, message: 'Đơn đăng ký đã được gửi thành công.' });
  } catch (err) {
    await client.query('ROLLBACK');
    next(err);
  } finally {
    client.release();
  }
});

// GET /api/scholarship/applications  (admin view)
router.get('/applications', async (_req: Request, res: Response, next: NextFunction) => {
  try {
    const { rows } = await pool.query(`
      SELECT
        a.id, a.full_name, a.dob, a.cccd, a.email,
        p.name AS province, hs.name AS high_school,
        a.contact_address, a.status, a.submitted_at,
        json_agg(json_build_object('priority', am.priority, 'category', c.name) ORDER BY am.priority) AS majors
      FROM scholarship_application a
      LEFT JOIN province p    ON p.id  = a.province_id
      LEFT JOIN high_school hs ON hs.id = a.high_school_id
      LEFT JOIN application_major am ON am.application_id = a.id
      LEFT JOIN category c ON c.id = am.category_id
      GROUP BY a.id, p.name, hs.name
      ORDER BY a.submitted_at DESC
    `);
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

export default router;
