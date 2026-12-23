# Proposal: Căng Tin Nhanh

Dự án demo cho Workshop 2 · Nhóm 3 người · Web đặt món trước tại căng tin

## 1. Tổng quan

Căng Tin Nhanh là một trang web giúp người mua xem thực đơn, chọn món, đặt trước và nhận mã lấy đồ. Đây là bản mô phỏng để thực hành quy trình làm việc nhóm, chưa dùng để bán hàng thật.

## 2. Vấn đề

- Giờ ra chơi ngắn nhưng nhiều người mua cùng lúc.
- Người mua phải xếp hàng rồi mới chọn món.
- Người mua không biết trước tổng tiền.

## 3. Người dùng và mục tiêu

**Người dùng chính:** học sinh, sinh viên mua đồ ở căng tin, chủ yếu dùng điện thoại.

**Mục tiêu sản phẩm:** người dùng chọn và đặt được món trên một trang, không cần tạo tài khoản.

**Mục tiêu học tập:** nhóm đi hết quy trình Issue → Branch → PR → Review → Merge.

## 4. Giải pháp

Luồng sử dụng: mở trang → xem thực đơn → thêm món vào giỏ → xem tổng tiền → đặt món → nhận mã 4 số.

## 5. Phạm vi MVP

| Chức năng | Mô tả | Hoàn thành khi |
| --- | --- | --- |
| Thực đơn | Hiện món, giá và nút Thêm | Thấy đủ 5 món |
| Giỏ hàng | Thêm món, tính tổng, lưu giỏ | Tổng đúng, tải lại trang vẫn còn |
| Đặt món | Tạo mã lấy đồ, xóa giỏ | Có mã 4 số, giỏ trống thì báo lỗi |

**Chưa làm ở bản này:** đăng nhập, thanh toán online, máy chủ, trang quản lý cho căng tin.

## 6. Công nghệ và kiến trúc

- HTML, CSS, JavaScript thuần.
- Giỏ hàng lưu bằng localStorage trên trình duyệt.
- Công cụ: Google Antigravity, Git, GitHub.

```
index.html
css/style.css
js/menu.js      dữ liệu và hiển thị món
js/cart.js      giỏ hàng
js/order.js     đặt món
AGENTS.md       quy tắc của nhóm
```

**Giao kèo giữa các phần:** menu.js khai báo MENU (id, name, price). cart.js cung cấp addToCart(id), getCart() và clearCart(). order.js dùng MENU, getCart() và clearCart().

## 7. Phân công

| Thành viên | Phụ trách | Branch | Review PR của |
| --- | --- | --- | --- |
| A | Thực đơn | feature/menu | C |
| B | Giỏ hàng | feature/cart | A |
| C | Đặt món | feature/order | B |

## 8. Kế hoạch thực hiện

1. **Chuẩn bị:** tạo repo, khung dự án và 3 Issue.
2. **Chuẩn hóa:** thêm AGENTS.md.
3. **Xây dựng:** mỗi người làm một chức năng trên branch riêng.
4. **Ghép:** review, merge và xử lý conflict.
5. **Kiểm thử:** chạy trọn luồng đặt món trên màn hình điện thoại.

## 9. Rủi ro

| Rủi ro | Cách giảm |
| --- | --- |
| Các phần không khớp nhau | Chốt giao kèo trước khi code |
| Git conflict | PR nhỏ, cập nhật main thường xuyên |
| Agent sửa ngoài phạm vi | Đọc kế hoạch và xem code trước khi commit |
| Thiếu thời gian | Ưu tiên luồng đặt món, để giao diện sau |

## 10. Hướng phát triển

Thêm máy chủ để căng tin nhận đơn thật, chọn giờ lấy món, thanh toán online và thống kê món bán chạy.
