const { pool, initDb } = require("./db");
const products = require("./seed/products.json");

async function seed() {
  await initDb();
  for (const p of products) {
    await pool.query(
      `INSERT INTO products (name, category, price, size, drive_file_id)
       VALUES ($1, $2, $3, $4, $5)
       ON CONFLICT (name) DO UPDATE SET
         category      = EXCLUDED.category,
         price         = EXCLUDED.price,
         size          = EXCLUDED.size,
         drive_file_id = EXCLUDED.drive_file_id`,
      [p.name, p.category, p.price, p.size, p.driveFileId]
    );
  }
  console.log(`Seeded ${products.length} products`);
  await pool.end();
}

seed().catch((err) => {
  console.error(err);
  process.exit(1);
});