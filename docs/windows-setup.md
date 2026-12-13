# Chuẩn bị trên Windows

## Công cụ ban đầu

Chuẩn bị tài khoản GitHub, Git for Windows và trình soạn thảo như VS Code. Dùng tài khoản cá nhân của từng thành viên để giữ đúng tác giả đóng góp. Trang mẫu chỉ cần trình duyệt.

Mở PowerShell và kiểm tra:

```powershell
git --version
```

Nếu chưa nhận lệnh sau khi cài Git, đóng và mở lại terminal. Không thay đổi Execution Policy chỉ để làm các bước Git này.

## Cấu hình tên và email commit

Thay ví dụ bằng tên và email gắn với tài khoản GitHub của bạn; có thể dùng email noreply GitHub cung cấp.

```powershell
git config --global user.name "Ten cua ban"
git config --global user.email "email-cua-ban"
```

Trên máy dùng chung, đặt cấu hình trong repo bằng cách bỏ `--global`. Không dùng danh tính của thành viên khác.

## Clone repository của đội

Trên GitHub, mở repo đội, chọn Code và sao chép URL HTTPS. Ví dụ bên dưới phải thay `OWNER` và `TEAM-REPO` bằng giá trị thật:

```powershell
cd $HOME
mkdir ITSC-Projects
cd ITSC-Projects
git clone https://github.com/OWNER/TEAM-REPO.git
cd TEAM-REPO
git status
```

Nếu thư mục đã tồn tại thì chỉ dùng `cd`, không cần tạo lại. Nếu repo private báo không tìm thấy, kiểm tra tài khoản đăng nhập và lời mời truy cập. Khi Git yêu cầu xác thực, dùng luồng đăng nhập trình duyệt/Git Credential Manager; không chia sẻ token hoặc đưa thông tin xác thực vào URL.

Clone xong, mở thư mục repo bằng **File → Open Folder** trong VS Code. Đọc README ngay trong repo vừa clone để biết cách chạy sản phẩm. Mở tab Issues của repo đội để nhận việc. [Đề bài do BTC công bố](project-brief.md)

## Một số lỗi thường gặp

| Triệu chứng | Cách xử lý |
|---|---|
| `git` không được nhận diện | Kiểm tra cài đặt Git, mở terminal mới |
| `not a git repository` | Chuyển vào thư mục repo đã clone |
| Không push được | Kiểm tra quyền, đăng nhập và branch; không chuyển sang push `main` |
| Đang có thay đổi khi muốn đổi branch | Kiểm tra `git status`, hoàn thành công việc hoặc hỏi mentor trước khi tiếp tục |
| Cảnh báo LF/CRLF | Kiểm tra diff; không chỉnh cấu hình toàn máy hoặc đổi toàn bộ file chỉ để tắt cảnh báo |

Khi hỏi mentor, gửi lệnh vừa chạy, thông báo lỗi đã loại thông tin nhạy cảm và kết quả `git status`.
