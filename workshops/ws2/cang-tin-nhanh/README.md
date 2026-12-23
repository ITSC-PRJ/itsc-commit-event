# Ví dụ thực hành WS2 · Căng Tin Nhanh

Thư mục này chứa ví dụ minh họa trọn vẹn cho **Workshop 2** (nhóm 3 người, dùng Google Antigravity + Git/GitHub), bám sát [PROPOSAL.md](PROPOSAL.md) và quy tắc cho AI agent tại [AGENTS.md](AGENTS.md).

## Cấu trúc thư mục

```text
cang-tin-nhanh/
├── README.md        # Hướng dẫn thực hành, 3 Issue mẫu, prompt & kịch bản conflict
├── PROPOSAL.md      # Đề bài & phạm vi MVP của nhóm 3 người
├── AGENTS.md        # Quy tắc chung để AI agent làm theo
├── starter/         # Khung có TODO + giao kèo để học viên tự thực hành
│   ├── index.html
│   ├── css/style.css
│   └── js/
│       ├── menu.js
│       ├── cart.js
│       └── order.js
└── solution/        # Bản hoàn chỉnh chạy ngay để trainer demo & đối chiếu
    ├── index.html
    ├── css/style.css
    └── js/
        ├── menu.js
        ├── cart.js
        └── order.js
```

## Cách chạy nhanh

Không cần cài package hay chạy server. Bạn chỉ cần:

- Mở trực tiếp `starter/index.html` hoặc `solution/index.html` bằng trình duyệt (double-click hoặc kéo thả vào tab mới).
- Hoặc dùng lệnh `/browser` trong Antigravity để mở và kiểm thử trên khung nhìn điện thoại (~`375px`).

> **Vì sao không dùng `type="module"`?** Mở file HTML qua giao thức `file://` sẽ bị trình duyệt chặn ES module (lỗi CORS). Nạp tuần tự bằng `<script src="js/..."></script>` giúp chạy ổn định ở cả `file://` lẫn static server.

## Giao kèo giữa các phần

| File | Trách nhiệm | Giao kèo toàn cục |
| --- | --- | --- |
| `js/menu.js` | Dữ liệu & hiển thị thực đơn | Khai báo `MENU` gồm 5 món `{ id, name, price }` |
| `js/cart.js` | Giỏ hàng & lưu `localStorage` | Cung cấp `addToCart(id)`, `getCart()`, `clearCart()` |
| `js/order.js` | Đặt món & tạo mã lấy đồ | Dùng `MENU`, `getCart()`, `clearCart()` |

```text
index.html
 ├── css/style.css
 ├── js/menu.js   -> MENU
 ├── js/cart.js   -> addToCart(id), getCart(), clearCart()
 └── js/order.js  -> dùng MENU, getCart(), clearCart()
```

## Hướng dẫn chia 3 Issue & prompt mẫu cho Antigravity

Khi thực hành, copy nội dung thư mục `starter/` vào repo riêng của nhóm (kèm `PROPOSAL.md` và `AGENTS.md`), tạo 3 Issue và chia branch theo đúng bảng dưới đây.

| Thành viên | Branch | File được sửa | Review PR của |
| --- | --- | --- | --- |
| A | `feature/menu` | `js/menu.js` | C |
| B | `feature/cart` | `js/cart.js` | A |
| C | `feature/order` | `js/order.js` | B |

### Issue 1 · Thực đơn (Thành viên A — `feature/menu`)
- **Tiêu chí xong:** Hiển thị đủ 5 món (tên, giá VNĐ) và nút **Thêm** gọi `addToCart(item.id)`.
- **Prompt mẫu (đủ Mục tiêu / Phạm vi / Tiêu chí):**
  > Đọc `AGENTS.md`. Trong `js/menu.js`, khai báo mảng `MENU` gồm 5 món căng tin (`id`, `name`, `price`), định dạng giá VNĐ và render vào `#menu-list` kèm nút "Thêm" gọi `addToCart(id)` (kiểm tra hàm tồn tại trước khi gọi). Không sửa file khác. Xong khi thấy đủ 5 món trên màn hình 375px.

### Issue 2 · Giỏ hàng (Thành viên B — `feature/cart`)
- **Tiêu chí xong:** Thêm món cộng dồn số lượng, tính đúng tổng tiền, tải lại trang (F5) vẫn giữ giỏ.
- **Prompt mẫu:**
  > Đọc `AGENTS.md`. Trong `js/cart.js`, hoàn thiện `getCart()`, `addToCart(id)`, `clearCart()` lưu bằng `localStorage` (bọc `try/catch`), tính tổng dựa trên `MENU` và render vào `#cart-items` và `#cart-total` (có trạng thái giỏ trống). Không sửa file khác. Xong khi thêm món đúng tổng và F5 không mất giỏ.

### Issue 3 · Đặt món (Thành viên C — `feature/order`)
- **Tiêu chí xong:** Giỏ trống thì báo lỗi rõ ràng; giỏ có món thì tạo mã 4 số, hiển thị tổng tiền và xóa giỏ.
- **Prompt mẫu:**
  > Đọc `AGENTS.md`. Trong `js/order.js`, hoàn thiện `generateOrderCode()` trả mã 4 chữ số và `handleOrder()` gắn vào nút `#order-btn`: dùng `getCart()`, `MENU`, `clearCart()`. Giỏ trống thì hiện thông báo lỗi ở `#order-result`; có món thì hiện mã 4 số + tổng tiền rồi xóa giỏ. Không sửa file khác.

## Kịch bản tạo & xử lý Git Conflict (luyện Slide 10)

Để luyện conflict an toàn sau khi cả 3 người đã xong phần JS:
1. Thành viên A và B cùng sửa dòng mô tả phụ (`<p class="site-subtitle">`) trong `index.html` trên hai branch khác nhau với hai câu khác nhau.
2. Merge PR của A trước vào `main`.
3. PR của B sẽ báo conflict — cả hai trao đổi chọn câu thống nhất, xóa dấu `<<<<<<<`, `=======`, `>>>>>>>`, thử lại trên trình duyệt, commit và merge.

## Checklist review PR nhanh (Slide 11–12)
- [ ] PR ghi rõ `Closes #<số-issue>`, thay đổi gì và đã thử ra sao.
- [ ] Chỉ sửa file đúng phạm vi Issue (không đụng file thành viên khác).
- [ ] Đúng giao kèo trong [AGENTS.md](AGENTS.md) (`MENU`, `addToCart`, `getCart`, `clearCart`).
- [ ] Thử đủ 3 trường hợp: thêm món/tính tổng, F5 giữ giỏ, đặt món khi giỏ trống báo lỗi.
- [ ] Chạy kiểm tra cú pháp: `node --check js/menu.js js/cart.js js/order.js`.
- [ ] Không cuộn ngang ở viewport `375px`.

## Gợi ý lỗi thường gặp để demo (Slide 9)
| Loại lỗi | Ví dụ minh họa trên Căng Tin Nhanh |
| --- | --- |
| Cú pháp (`SyntaxError`) | Thiếu dấu phẩy giữa 2 món trong `MENU` ở `js/menu.js` |
| Khi chạy (`ReferenceError`) | Nạp `js/cart.js` trước `js/menu.js` khiến `MENU` chưa được khai báo |
| Logic | Trong `calculateTotal()`, cộng `item.price` nhưng quên nhân `entry.quantity` |
