# WS2 · Từ form đến database trong 60 phút

Dùng bản thực hành riêng tạo từ [Starter Pack](../../starter/). Nếu chạy trực tiếp trong repo sự kiện, vào thư mục `starter/`. Chuẩn bị Node.js 22.22.1. Phân vai người sửa UI, người sửa API, người kiểm thử và người review.

## 0–15 phút · Lần theo dữ liệu

Chạy `node server.mjs`, mở http://127.0.0.1:3000 và bật Network trong DevTools. Thêm “Thử loa”. Tìm POST /api/tasks trả 201 và GET trả danh sách mới. Đối chiếu `public/app.js` với câu lệnh INSERT trong `server.mjs`. Tải lại rồi khởi động lại server để kiểm tra dữ liệu còn nguyên.

## 15–35 phút · Issue giới hạn tên việc

Yêu cầu thực hành là giảm giới hạn từ 80 xuống 60 ký tự. Tạo hai Issue có liên kết và hai nhánh từ cùng main.

- Nhánh API thêm test gửi đúng 60 và 61 ký tự vào `server.test.mjs`. Mong đợi 201 và 400. Điều chỉnh số dòng dự kiến nếu thêm bản ghi thành công. Chạy `node --test server.test.mjs` để thấy lỗi trước khi sửa kiểm tra và thông báo ở server.
- Nhánh UI sửa maxlength, thêm gợi ý giới hạn trong `public/index.html`. Thử dán tên dài, gửi chuỗi chỉ có khoảng trắng và kiểm tra thông báo.

## 35–50 phút · Review và ghép nhánh

Trên bản thực hành, hai nhánh cùng sửa một dòng mô tả giới hạn trong README bằng cách diễn đạt khác nhau. Mở PR kèm kết quả, review chéo, merge API trước. Nhánh UI [cập nhật từ main và xử lý conflict](../../docs/github-workflow.md), giữ mô tả thống nhất 60 ký tự. Chạy lại test và khởi động lại server trước khi review lần cuối.

## 50–60 phút · Nghiệm thu

Người review thử thêm việc sau khi merge, tải lại và kiểm tra lỗi. Mỗi bạn chỉ ra một chỗ cần đổi khi chuyển sang sản phẩm đội. Ghi vào Issue nơi lưu dữ liệu khi deploy và cách kiểm tra sau lần triển khai kế tiếp.
