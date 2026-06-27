import { Router, Request, Response, NextFunction } from 'express';
import { pool } from '../db';

const router = Router();

// GET /api/categories
// Returns all faculties with their categories and departments
router.get('/', async (_req: Request, res: Response, next: NextFunction) => {
  try {
    const { rows } = await pool.query(`
      SELECT
        f.id   AS faculty_id,
        f.name AS faculty_name,
        c.id   AS category_id,
        c.name AS category_name,
        c.description,
        d.id   AS department_id,
        d.name AS department_name,
        d.description AS department_desc
      FROM faculty f
      JOIN category c ON c.faculty_id = f.id
      LEFT JOIN department d ON d.category_id = c.id
      ORDER BY f.id, c.id, d.id
    `);

    // Group into { name: faculty_name, departments: [{ name, desc }] }
    // matching frontend Category type
    const map = new Map<string, { name: string; departments: { name: string; desc: string }[] }>();

    for (const row of rows) {
      if (!map.has(row.category_name)) {
        map.set(row.category_name, { name: row.category_name, departments: [] });
      }
      if (row.department_id) {
        map.get(row.category_name)!.departments.push({
          name: row.department_name,
          desc: row.department_desc ?? '',
        });
      }
    }

    res.json(Array.from(map.values()));
  } catch (err) {
    next(err);
  }
});

// GET /api/categories/:id
router.get('/:id', async (req: Request, res: Response, next: NextFunction) => {
  try {
    const id = parseInt(req.params.id, 10);
    const { rows } = await pool.query(
      `SELECT c.*, f.name AS faculty_name
       FROM category c
       JOIN faculty f ON f.id = c.faculty_id
       WHERE c.id = $1`,
      [id],
    );
    if (!rows.length) {
      res.status(404).json({ error: 'Category not found' });
      return;
    }

    const [cat] = rows;

    const [deptRes, teacherRes] = await Promise.all([
      pool.query('SELECT * FROM department WHERE category_id = $1 ORDER BY id', [id]),
      pool.query('SELECT * FROM teacher WHERE category_id = $1 ORDER BY id', [id]),
    ]);

    res.json({
      ...cat,
      departments: deptRes.rows,
      teachers: teacherRes.rows,
    });
  } catch (err) {
    next(err);
  }
});

export default router;
