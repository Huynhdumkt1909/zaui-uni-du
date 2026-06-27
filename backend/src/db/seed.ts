import fs from 'fs';
import path from 'path';
import { pool } from './index';

async function seed(): Promise<void> {
  const sql = fs.readFileSync(
    path.join(__dirname, '../../seed/seed.sql'),
    'utf-8',
  );
  const client = await pool.connect();
  try {
    await client.query(sql);
    console.log('Seed data inserted successfully.');
  } finally {
    client.release();
    await pool.end();
  }
}

seed().catch((err) => {
  console.error('Seed failed:', err);
  process.exit(1);
});
