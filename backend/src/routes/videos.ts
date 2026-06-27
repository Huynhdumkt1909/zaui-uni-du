import { Router, Request, Response, NextFunction } from 'express';
import { pool } from '../db';

const router = Router();

// GET /api/videos?limit=10
router.get('/', async (req: Request, res: Response, next: NextFunction) => {
  try {
    const limit = Math.min(parseInt(req.query.limit as string || '10', 10), 50);

    const { rows } = await pool.query(
      `SELECT id, thumbnail_url AS img, views::text
       FROM video_item
       ORDER BY published_at DESC
       LIMIT $1`,
      [limit],
    );

    res.json(rows);
  } catch (err) {
    next(err);
  }
});

export default router;
