import { Router, Request, Response, NextFunction } from 'express';
import { pool } from '../db';

const router = Router();

// GET /api/news?limit=10&offset=0
router.get('/', async (req: Request, res: Response, next: NextFunction) => {
  try {
    const limit = Math.min(parseInt(req.query.limit as string || '10', 10), 50);
    const offset = parseInt(req.query.offset as string || '0', 10);

    const { rows } = await pool.query(
      `SELECT id, title, description AS desc, image_url AS img
       FROM news_item
       ORDER BY published_at DESC
       LIMIT $1 OFFSET $2`,
      [limit, offset],
    );

    res.json(rows);
  } catch (err) {
    next(err);
  }
});

// GET /api/news/:id
router.get('/:id', async (req: Request, res: Response, next: NextFunction) => {
  try {
    const id = parseInt(req.params.id, 10);
    const { rows } = await pool.query(
      'SELECT * FROM news_item WHERE id = $1',
      [id],
    );
    if (!rows.length) {
      res.status(404).json({ error: 'News not found' });
      return;
    }
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
});

export default router;
