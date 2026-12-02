const API_URL = "/api/products";
const EMAIL = "hello@alifbyalishaaltaf.com";

const gridEl = document.getElementById("product-grid");
const filterContainer = document.getElementById("category-filters");

const CATEGORY_LABELS = {
  Kurtas: "Kurtas",
  Sets: "Co-ord Sets",
  Dresses: "Dresses",
};

const priceFormatter = new Intl.NumberFormat("en-IN", {
  style: "currency",
  currency: "INR",
  maximumFractionDigits: 0,
});

// Newest request wins, so a slow earlier response can't overwrite a newer filter.
let latestRequest = 0;

function driveImageUrl(fileId) {
  return `https://lh3.googleusercontent.com/d/${encodeURIComponent(fileId)}`;
}

function showMessage(text) {
  const p = document.createElement("p");
  p.className = "grid-message";
  p.textContent = text;
  gridEl.replaceChildren(p);
}

function buildCard(item) {
  const article = document.createElement("article");
  article.className = "product-card";

  const img = document.createElement("img");
  img.src = driveImageUrl(item.drive_file_id);
  img.alt = item.name;
  img.loading = "lazy";
  img.addEventListener("error", () => {
    img.alt = "Image unavailable";
    img.style.opacity = "0.5";
  });

  const info = document.createElement("div");
  info.className = "product-info";

  const category = document.createElement("span");
  category.className = "product-category";
  category.textContent = CATEGORY_LABELS[item.category] || item.category;

  const title = document.createElement("h4");
  title.className = "product-title";
  title.textContent = item.name;

  const price = document.createElement("p");
  price.className = "product-price";
  price.textContent = priceFormatter.format(Number(item.price));

  const subject = `Order Inquiry: ${item.name} (${priceFormatter.format(Number(item.price))})`;
  const link = document.createElement("a");
  link.className = "inquire-link";
  link.href = `mailto:${EMAIL}?subject=${encodeURIComponent(subject)}`;
  link.textContent = "Inquire to order";

  info.append(category, title, price, link);
  article.append(img, info);
  return article;
}

async function loadProducts(category) {
  const requestId = ++latestRequest;
  showMessage("Loading collection…");

  const url = category === "All" ? API_URL : `${API_URL}?category=${encodeURIComponent(category)}`;

  try {
    const res = await fetch(url, { headers: { Accept: "application/json" } });
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const items = await res.json();

    if (requestId !== latestRequest) return; // a newer filter was clicked meanwhile

    if (items.length === 0) {
      showMessage("No pieces in this category yet.");
      return;
    }
    gridEl.replaceChildren(...items.map(buildCard));
  } catch (err) {
    console.error(err);
    if (requestId === latestRequest) {
      showMessage("We couldn't load the collection. Please try again shortly.");
    }
  }
}

filterContainer.addEventListener("click", (event) => {
  const btn = event.target.closest(".filter-btn");
  if (!btn) return;

  document.querySelectorAll(".filter-btn").forEach((b) => b.classList.remove("active"));
  btn.classList.add("active");
  loadProducts(btn.dataset.category);
});

loadProducts("All");