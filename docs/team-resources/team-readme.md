# ITSCommit · Hướng dẫn cho đội thi

Bốn thành viên cùng clone repo đội do BTC gửi, nhận Issue và gửi PR về `main` của đội mình.

## Khi nhận link repo

1. Mở link repo BTC gửi. Nếu không truy cập được, báo người gửi link để được cấp quyền.
2. Clone repo về máy, mở thư mục bằng VS Code rồi chạy `git status` trong terminal. [Hướng dẫn từng bước trên Windows](../windows-setup.md)
3. Mở Issue **Xác nhận môi trường của từng thành viên** do BTC tạo sẵn. Mỗi bạn bình luận vào cùng Issue, ghi mình đã clone thành công hoặc đang vướng ở bước nào.
4. Thống nhất một bạn cập nhật bảng thành viên bên dưới qua PR.

## Tuần 1 · Điền [Proposal](proposal.md)

Đọc [đề bài](../project-brief.md), chọn một việc người dùng cần làm từ đầu đến cuối và chốt tiêu chí nghiệm thu. Dùng [playbook bốn thành viên](../team-playbook.md) để chia Issue và ghép bản đầu tiên.

## Làm việc cùng đội

Nhận Issue, sửa trên branch riêng, chạy thử rồi gửi PR để một đồng đội khác review và approve. Nhánh tính năng dùng `feature/<ten-tinh-nang>`, nhánh sửa lỗi dùng `fix/<ten-loi>`. Mọi thay đổi vào `main` đều qua PR. Mỗi người cần **ít nhất hai PR hợp lệ đã merge**. [Hướng dẫn GitHub](../github-workflow.md) · [Bảng theo dõi đóng góp](team-progress.md)

Có thể dùng AI để hỗ trợ từng Issue. Trước khi gửi thay đổi, tự đọc code, chạy thử và giải thích được kết quả. [Dùng AI khi làm Issue](../team-playbook.md#khi-dùng-ai-cho-một-issue)

## Phần đội cập nhật để bàn giao

### Cách chạy

Sau khi clone repo đội, mở terminal tại thư mục gốc. Mẫu dùng Node.js 22.22.1 có sẵn SQLite, không cần cài thư viện ngoài. Trong repo sự kiện, chuyển vào thư mục `starter/` trước.

```sh
node --version
node --test server.test.mjs
node server.mjs
```

Mở http://127.0.0.1:3000, thêm “Thử loa”, tải lại và kiểm tra dữ liệu. Dừng bằng Ctrl+C. Để đổi cổng, sao chép `.env.example` thành `.env`, sửa PORT rồi chạy `node --env-file=.env server.mjs`.

Mẫu học local dùng giao diện trong `public/`, API trong `server.mjs` và file `tasks.sqlite`. Khi làm sản phẩm, thay ví dụ bằng luồng của đội, cập nhật hướng dẫn và CI. Để deploy, dùng API có lưu trữ bền vững hoặc database do đội cấu hình, kiểm tra lại sau khi triển khai bản mới. Không đưa khóa bí mật vào mã trình duyệt.

### Thông tin sản phẩm và đội

| Nội dung | Đội điền khi có thông tin |
|---|---|
| Sản phẩm | Tên, người dùng, vấn đề, mục tiêu và các chức năng đã hoàn thành |
| Hồ sơ | Link deploy công khai, repo, slide và video demo 2 phút |
| Tech Challenge | Hướng đã chọn, cách tích hợp và thao tác kiểm tra |
| Nguồn | Link thư viện, template và mã nguồn mở đã dùng |

| Thành viên | Link GitHub cá nhân | Phần việc phụ trách |
|---|---|---|
| Thành viên 1 | Cập nhật | Cập nhật |
| Thành viên 2 | Cập nhật | Cập nhật |
| Thành viên 3 | Cập nhật | Cập nhật |
| Thành viên 4 | Cập nhật | Cập nhật |

### Tài liệu hỗ trợ

[Cách chia việc và đặt thư mục mã](../team-playbook.md) · [Checklist kiểm thử và bàn giao](../testing-and-demo.md)
