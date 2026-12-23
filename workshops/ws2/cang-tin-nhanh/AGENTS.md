# AGENTS.md — Quy tắc cho AI agent (Căng Tin Nhanh)

File này định nghĩa quy tắc chung để AI agent trong Antigravity và 3 thành viên cùng làm việc trên dự án **Căng Tin Nhanh** mà không giẫm chân lên nhau.

## 1. Phạm vi & công nghệ cố định
- Chỉ dùng **HTML, CSS, JavaScript thuần** và **`localStorage`** trên trình duyệt.
- **Không** cài thêm thư viện, framework, bundler hay backend/máy chủ.
- **Không** làm các phần ngoài MVP: đăng nhập, thanh toán online, trang quản lý căng tin.
- Nạp script theo thứ tự cổ điển (`<script src="js/..."></script>`), không dùng `type="module"` để mở trực tiếp `index.html` vẫn chạy được.

## 2. Giao kèo giữa các phần (không tự ý đổi)
- `js/menu.js`: khai báo hằng toàn cục `MENU` là mảng gồm `{ id, name, price }` (đủ 5 món, `price` là số nguyên VNĐ dương).
- `js/cart.js`: cung cấp 3 hàm toàn cục:
  - `addToCart(id)`: thêm 1 món vào giỏ hoặc tăng số lượng, lưu `localStorage`, cập nhật giao diện giỏ.
  - `getCart()`: trả về mảng `{ id, quantity }` đọc từ `localStorage` (mảng rỗng nếu chưa có hoặc dữ liệu hỏng).
  - `clearCart()`: xóa giỏ trong `localStorage` và cập nhật giao diện giỏ.
- `js/order.js`: chỉ sử dụng `MENU`, `getCart()` và `clearCart()` để kiểm tra giỏ trống, tính tổng tiền và tạo mã lấy đồ 4 chữ số.

## 3. Quy ước đặt tên & trình bày
- **JavaScript:** `camelCase` cho hàm/biến (`addToCart`, `getCart`, `clearCart`, `renderMenu`); `UPPER_SNAKE_CASE` cho hằng (`MENU`, `CART_STORAGE_KEY`).
- **CSS:** `kebab-case` cho class (`.menu-item`, `.cart-summary`, `.order-message--error`).
- **Thụt lề:** 2 spaces, UTF-8, LF, kết thúc file có dòng trống (theo `.editorconfig`).
- **Hàm gọn:** mỗi hàm làm một việc rõ ràng, dễ đọc khi review.

## 4. Quy ước Git & phạm vi Issue
- Mỗi thành viên chỉ sửa file thuộc Issue mình phụ trách (A: `js/menu.js`, B: `js/cart.js`, C: `js/order.js`).
- Nếu cần sửa `index.html`, `css/style.css` hoặc đổi giao kèo, **hỏi cả nhóm trước**.
- Commit theo mẫu: `feat:` thêm chức năng, `fix:` sửa lỗi, `docs:` tài liệu.
- Nhánh: `feature/menu`, `feature/cart`, `feature/order`.
- Không đưa mật khẩu, token hay thông tin cá nhân vào chat và code.

## 5. Tiêu chí kiểm tra trước khi xong
- Mở `index.html` trên màn hình điện thoại (~`375px`) không cuộn ngang.
- Chạy `node --check` trên file JS vừa sửa để bắt lỗi cú pháp.
- Kiểm tra đủ 3 trường hợp: thành công (đủ 5 món → thêm giỏ → mã 4 số), giữ giỏ sau khi tải lại trang (F5), và báo lỗi khi đặt món lúc giỏ trống.
