/**
 * Thành viên B (nhánh feature/cart) phụ trách file này.
 * Giao kèo: cung cấp addToCart(id), getCart() và clearCart().
 */

const CART_STORAGE_KEY = "cang-tin-nhanh-cart";

function getCart() {
  // TODO: Đọc giỏ hàng từ localStorage theo CART_STORAGE_KEY.
  // Bọc try/catch phòng JSON lỗi và trả về mảng các mục { id, quantity }.
  return [];
}

function addToCart(id) {
  // TODO: Thêm món theo id (hoặc tăng quantity nếu đã có trong giỏ).
  // Lưu lại vào localStorage và gọi renderCart().
  void id;
}

function clearCart() {
  // TODO: Xóa giỏ hàng khỏi localStorage và gọi renderCart().
}

function calculateTotal(cart) {
  // TODO: Dựa vào MENU và cart ({ id, quantity }), tính tổng tiền.
  void cart;
  return 0;
}

function renderCart() {
  const cartItems = document.getElementById("cart-items");
  const cartTotal = document.getElementById("cart-total");
  if (!cartItems || !cartTotal) return;

  // TODO: Hiển thị trạng thái giỏ trống hoặc danh sách món + số lượng + thành tiền.
  // TODO: Cập nhật tổng tiền vào #cart-total.
}

if (typeof document !== "undefined") {
  document.addEventListener("DOMContentLoaded", renderCart);
}
