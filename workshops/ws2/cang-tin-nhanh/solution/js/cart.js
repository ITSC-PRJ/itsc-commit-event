/**
 * Thành viên B (nhánh feature/cart): quản lý giỏ hàng và lưu localStorage.
 * Giao kèo: cung cấp addToCart(id), getCart() và clearCart().
 */

const CART_STORAGE_KEY = "cang-tin-nhanh-cart";

function getCart() {
  try {
    const raw = localStorage.getItem(CART_STORAGE_KEY);
    if (!raw) return [];

    const parsed = JSON.parse(raw);
    if (!Array.isArray(parsed)) return [];

    return parsed.filter(
      (entry) =>
        entry &&
        typeof entry.id === "string" &&
        typeof entry.quantity === "number" &&
        entry.quantity > 0
    );
  } catch {
    return [];
  }
}

function saveCart(cart) {
  try {
    localStorage.setItem(CART_STORAGE_KEY, JSON.stringify(cart));
  } catch {
    // Bỏ qua khi trình duyệt chặn localStorage
  }
}

function addToCart(id) {
  if (typeof MENU === "undefined") return;

  const menuItem = MENU.find((item) => item.id === id);
  if (!menuItem) return;

  const cart = getCart();
  const existing = cart.find((entry) => entry.id === id);

  if (existing) {
    existing.quantity += 1;
  } else {
    cart.push({ id, quantity: 1 });
  }

  saveCart(cart);
  renderCart();
}

function clearCart() {
  try {
    localStorage.removeItem(CART_STORAGE_KEY);
  } catch {
    // Bỏ qua khi trình duyệt chặn localStorage
  }
  renderCart();
}

function calculateTotal(cart) {
  if (typeof MENU === "undefined") return 0;

  let total = 0;
  for (const entry of cart) {
    const item = MENU.find((menuItem) => menuItem.id === entry.id);
    if (item) {
      total += item.price * entry.quantity;
    }
  }
  return total;
}

function renderCart() {
  const cartItems = document.getElementById("cart-items");
  const cartTotal = document.getElementById("cart-total");
  if (!cartItems || !cartTotal) return;

  const cart = getCart();
  cartItems.textContent = "";

  if (cart.length === 0) {
    const empty = document.createElement("p");
    empty.className = "empty-state";
    empty.textContent = "Giỏ hàng đang trống. Hãy chọn món từ thực đơn nhé.";
    cartItems.appendChild(empty);
    cartTotal.textContent = formatPrice(0);
    return;
  }

  for (const entry of cart) {
    const item =
      typeof MENU !== "undefined"
        ? MENU.find((menuItem) => menuItem.id === entry.id)
        : undefined;
    if (!item) continue;

    const row = document.createElement("div");
    row.className = "cart-item";

    const info = document.createElement("div");
    info.className = "cart-item-info";

    const name = document.createElement("p");
    name.className = "cart-item-name";
    name.textContent = item.name;

    const meta = document.createElement("p");
    meta.className = "cart-item-meta";
    meta.textContent = `${formatPrice(item.price)} × ${entry.quantity}`;

    info.appendChild(name);
    info.appendChild(meta);

    const subtotal = document.createElement("p");
    subtotal.className = "cart-item-subtotal";
    subtotal.textContent = formatPrice(item.price * entry.quantity);

    row.appendChild(info);
    row.appendChild(subtotal);
    cartItems.appendChild(row);
  }

  cartTotal.textContent = formatPrice(calculateTotal(cart));
}

if (typeof document !== "undefined") {
  document.addEventListener("DOMContentLoaded", renderCart);
}
