const path = require("path");
const express = require("express");
const { pool, initDb } = require("./db");

const app = express();
const PORT = Number(process.env.PORT || 3000);
const CATEGORIES = ["Kurtas", "Sets", "Dresses"];

app.disable("x-powered-by");
app.use(express.json());

// Local development only: serve the frontend from the same origin so fetch("/api/...") works.
// Never set this in production, where S3 and CloudFront serve the frontend.
if (process.env.SERVE_STATIC === "true") {
  app.use(express.static(path.join(__dirname, "..")));
}

// ALB health check. No database call, so a brief DB hiccup doesn't remove every instance.
app.get("/api/health", (req, res) => {
  res.status(200).json({ status: "ok" });
});

// All products, or one category: /api/products?category=Kurtas
app.get("/api/products", async (req, res, next) => {
  const { category } = req.query;
  if (category !== undefined && !CATEGORIES.includes(category)) {
    return res.status(400).json({ error: "Unknown category" });
  }
  try {
    const columns = "id, name, category, price, size, drive_file_id";
    const { rows } = category
      ? await pool.query(
          `SELECT ${columns} FROM products WHERE category = $1 ORDER BY id`,
          [category]
        )
      : await pool.query(`SELECT ${columns} FROM products ORDER BY id`);
    res.json(rows);
  } catch (err) {
    next(err);
  }
});

// One product by ID
app.get("/api/products/:id", async (req, res, next) => {
  const id = Number(req.params.id);
  if (!Number.isInteger(id) || id <= 0) {
    return res.status(400).json({ error: "Invalid product id" });
  }
  try {
    const { rows } = await pool.query(
      "SELECT id, name, category, price, size, drive_file_id FROM products WHERE id = $1",
      [id]
    );
    if (rows.length === 0) {
      return res.status(404).json({ error: "Product not found" });
    }
    res.json(rows[0]);
  } catch (err) {
    next(err);
  }
});

// Unknown /api paths
app.use("/api", (req, res) => {
  res.status(404).json({ error: "Not found" });
});

// Unexpected errors: details go to the logs, not to the browser
app.use((err, req, res, next) => {
  console.error(err);
  res.status(500).json({ error: "Internal server error" });
});

async function start() {
  await initDb();
  app.listen(PORT, () => console.log(`API listening on port ${PORT}`));
}

start().catch((err) => {
  console.error("Failed to start:", err);
  process.exit(1);
});