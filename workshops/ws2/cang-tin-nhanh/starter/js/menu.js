/**
 * Thành viên A (nhánh feature/menu) phụ trách file này.
 * Giao kèo: khai báo hằng toàn cục MENU gồm đủ 5 món { id, name, price }.
 */

const MENU = [
  // TODO: Khai báo đủ 5 món ăn/đồ uống ở căng tin.
  // Ví dụ:
  // { id: "banh-mi-trung", name: "Bánh mì trứng", price: 15000 },
];

function formatPrice(price) {
  return `${Number(price).toLocaleString("vi-VN")} ₫`;
}

function renderMenu() {
  const menuList = document.getElementById("menu-list");
  if (!menuList) return;

  // TODO: Nếu MENU rỗng, giữ thông báo empty state.
  // TODO: Với mỗi món trong MENU, tạo phần tử .menu-item gồm tên, giá VNĐ
  //       và nút "Thêm" gọi addToCart(item.id) (kiểm tra typeof addToCart === "function").
}

if (typeof document !== "undefined") {
  document.addEventListener("DOMContentLoaded", renderMenu);
}
