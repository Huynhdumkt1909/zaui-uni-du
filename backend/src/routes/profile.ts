import { Router, Request, Response, NextFunction } from 'express';
import { pool } from '../db';

const router = Router();

// GET /api/profile?studentId=1
// In production this would use JWT/Zalo auth token; here uses studentId for demo
router.get('/', async (req: Request, res: Response, next: NextFunction) => {
  try {
    const studentId = req.query.studentId
      ? parseInt(req.query.studentId as string, 10)
      : 1; // default to first student for demo

    const { rows } = await pool.query(
      `SELECT s.full_name AS name, f.name AS faculty, s.student_code AS "studentId", s.address
       FROM student s
       LEFT JOIN faculty f ON f.id = s.faculty_id
       WHERE s.id = $1`,
      [studentId],
    );

    if (!rows.length) {
      res.status(404).json({ error: 'Student not found' });
      return;
    }

    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
});

export default router;
