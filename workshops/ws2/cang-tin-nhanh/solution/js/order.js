/**
 * Thành viên C (nhánh feature/order): đặt món và tạo mã lấy đồ 4 số.
 * Giao kèo: dùng MENU, getCart() và clearCart().
 */

function generateOrderCode() {
  const num = Math.floor(Math.random() * 10000);
  return String(num).padStart(4, "0");
}

function showOrderError(message) {
  const result = document.getElementById("order-result");
  if (!result) return;

  result.className = "order-message order-message--error";
  result.textContent = message;
}

function showOrderSuccess(orderCode, totalAmount) {
  const result = document.getElementById("order-result");
  if (!result) return;

  result.className = "order-message order-message--success";
  result.textContent = "";

  const textStart = document.createTextNode("Đặt món thành công! Mã lấy đồ của bạn là ");
  const codeEl = document.createElement("strong");
  codeEl.className = "order-code";
  codeEl.textContent = orderCode;
  const textEnd = document.createTextNode(
    `. Tổng tiền: ${formatPrice(totalAmount)}.`
  );

  result.appendChild(textStart);
  result.appendChild(codeEl);
  result.appendChild(textEnd);
}

function computeOrderTotal(cart) {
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

function handleOrder() {
  const cart = typeof getCart === "function" ? getCart() : [];
  if (cart.length === 0) {
    showOrderError("Giỏ hàng đang trống. Vui lòng thêm ít nhất 1 món trước khi đặt.");
    return;
  }

  const totalAmount = computeOrderTotal(cart);
  const orderCode = generateOrderCode();

  if (typeof clearCart === "function") {
    clearCart();
  }

  showOrderSuccess(orderCode, totalAmount);
}

function initOrder() {
  const orderBtn = document.getElementById("order-btn");
  if (!orderBtn) return;

  orderBtn.addEventListener("click", handleOrder);
}

if (typeof document !== "undefined") {
  document.addEventListener("DOMContentLoaded", initOrder);
}
