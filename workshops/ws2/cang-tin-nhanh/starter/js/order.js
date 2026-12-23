/**
 * Thành viên C (nhánh feature/order) phụ trách file này.
 * Giao kèo: dùng MENU, getCart() và clearCart().
 */

function generateOrderCode() {
  // TODO: Trả về mã lấy đồ gồm đúng 4 chữ số (chuỗi, ví dụ "0482").
  return "0000";
}

function showOrderMessage(text, type) {
  const result = document.getElementById("order-result");
  if (!result) return;

  result.className = "order-message";
  if (type === "error") {
    result.classList.add("order-message--error");
  } else if (type === "success") {
    result.classList.add("order-message--success");
  }
  result.textContent = text;
}

function handleOrder() {
  // TODO:
  // 1. Lấy giỏ hàng từ getCart().
  // 2. Nếu giỏ trống -> gọi showOrderMessage(..., "error").
  // 3. Nếu có món -> tính tổng tiền từ MENU, sinh mã bằng generateOrderCode(),
  //    gọi clearCart() và hiển thị xác nhận kèm mã 4 số + tổng tiền.
}

function initOrder() {
  const orderBtn = document.getElementById("order-btn");
  if (!orderBtn) return;

  orderBtn.addEventListener("click", handleOrder);
}

if (typeof document !== "undefined") {
  document.addEventListener("DOMContentLoaded", initOrder);
}
