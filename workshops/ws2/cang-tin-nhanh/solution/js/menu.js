/**
 * Thành viên A (nhánh feature/menu): dữ liệu và hiển thị thực đơn.
 * Giao kèo: khai báo hằng toàn cục MENU gồm đủ 5 món { id, name, price }.
 */

const MENU = [
  { id: "banh-mi-trung", name: "Bánh mì trứng ốp la", price: 15000 },
  { id: "xoi-ga", name: "Xôi gà xé", price: 20000 },
  { id: "mi-xao-bo", name: "Mì xào bò", price: 30000 },
  { id: "tra-dao", name: "Trà đào cam sả", price: 18000 },
  { id: "sua-dau-nanh", name: "Sữa đậu nành đá", price: 12000 },
];

function formatPrice(price) {
  return `${Number(price).toLocaleString("vi-VN")} ₫`;
}

function renderMenu() {
  const menuList = document.getElementById("menu-list");
  if (!menuList) return;

  menuList.textContent = "";

  if (MENU.length === 0) {
    const empty = document.createElement("p");
    empty.className = "empty-state";
    empty.textContent = "Chưa có món nào trong thực đơn.";
    menuList.appendChild(empty);
    return;
  }

  for (const item of MENU) {
    const card = document.createElement("article");
    card.className = "menu-item";

    const info = document.createElement("div");
    info.className = "menu-item-info";

    const name = document.createElement("p");
    name.className = "menu-item-name";
    name.textContent = item.name;

    const price = document.createElement("p");
    price.className = "menu-item-price";
    price.textContent = formatPrice(item.price);

    info.appendChild(name);
    info.appendChild(price);

    const addBtn = document.createElement("button");
    addBtn.className = "btn btn-primary";
    addBtn.type = "button";
    addBtn.textContent = "Thêm";
    addBtn.setAttribute("aria-label", `Thêm ${item.name} vào giỏ`);
    addBtn.addEventListener("click", () => {
      if (typeof addToCart === "function") {
        addToCart(item.id);
      }
    });

    card.appendChild(info);
    card.appendChild(addBtn);
    menuList.appendChild(card);
  }
}

if (typeof document !== "undefined") {
  document.addEventListener("DOMContentLoaded", renderMenu);
}
