import { Router, Request, Response, NextFunction } from 'express';
import { pool } from '../db';

const router = Router();

// GET /api/schedule?studentId=1&date=2025-07-22
router.get('/', async (req: Request, res: Response, next: NextFunction) => {
  try {
    const studentId = req.query.studentId ? parseInt(req.query.studentId as string, 10) : null;
    const date = req.query.date as string | undefined;

    let query = `
      SELECT
        s.id,
        c.name  AS course,
        s.lesson,
        s.scheduled_date,
        s.start_time,
        s.end_time,
        s.room
      FROM schedule_item s
      JOIN course c ON c.id = s.course_id
      WHERE 1=1
    `;
    const params: (number | string)[] = [];

    if (studentId) {
      params.push(studentId);
      query += ` AND s.student_id = $${params.length}`;
    }
    if (date) {
      params.push(date);
      query += ` AND s.scheduled_date = $${params.length}`;
    }

    query += ' ORDER BY s.scheduled_date, s.start_time';

    const { rows } = await pool.query(query, params);

    // Format to match frontend ScheduleItem type
    const result = rows.map((row) => ({
      id: row.id,
      course: row.course,
      dateLabel: formatDateLabel(row.scheduled_date),
      lesson: row.lesson ?? '',
      room: `Phòng ${row.room}`,
      time: `${row.start_time.slice(0, 5)} - ${row.end_time.slice(0, 5)}`,
    }));

    res.json(result);
  } catch (err) {
    next(err);
  }
});

function formatDateLabel(date: Date): string {
  const d = new Date(date);
  const today = new Date();
  const tomorrow = new Date(today);
  tomorrow.setDate(today.getDate() + 1);

  if (d.toDateString() === today.toDateString()) return 'Hôm nay';
  if (d.toDateString() === tomorrow.toDateString()) return 'Ngày mai';

  const dd = String(d.getDate()).padStart(2, '0');
  const mm = String(d.getMonth() + 1).padStart(2, '0');
  const yyyy = d.getFullYear();
  return `${dd}/${mm}/${yyyy}`;
}

export default router;
