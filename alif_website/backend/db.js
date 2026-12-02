const { Pool } = require("pg");

const pool = new Pool({
  host: process.env.DB_HOST,
  port: Number(process.env.DB_PORT || 5432),
  database: process.env.DB_NAME,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  ssl: process.env.DB_SSL === "true" ? { rejectUnauthorized: false } : false,
  max: 10,
});

// Creates the table if it doesn't exist. Runs at startup, inserts no data.
async function initDb() {
  await pool.query(`
    CREATE TABLE IF NOT EXISTS products (
      id             SERIAL PRIMARY KEY,
      name           TEXT NOT NULL UNIQUE,
      category       TEXT NOT NULL CHECK (category IN ('Kurtas', 'Sets', 'Dresses')),
      price          NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
      size           TEXT,
      drive_file_id  TEXT NOT NULL,
      created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
    )
  `);
}

module.exports = { pool, initDb };