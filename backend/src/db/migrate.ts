import fs from 'fs';
import path from 'path';
import { pool } from './index';

async function migrate(): Promise<void> {
  const sql = fs.readFileSync(
    path.join(__dirname, '../../migrations/001_init.sql'),
    'utf-8',
  );
  const client = await pool.connect();
  try {
    await client.query(sql);
    console.log('Migration applied successfully.');
  } finally {
    client.release();
    await pool.end();
  }
}

migrate().catch((err) => {
  console.error('Migration failed:', err);
  process.exit(1);
});
