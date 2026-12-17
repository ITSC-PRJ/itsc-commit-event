# Hướng dẫn chuẩn bị trước Workshop Git & GitHub Workflow

> **Quan trọng:** Buổi học chỉ có 60 phút nên phần cài đặt phải xong **trước buổi học ít nhất 1 ngày** và được mentor kiểm tra trước.

---

## A. Phần dành cho Học viên (làm trước buổi học · khoảng 20–30 phút)

1. **Tạo tài khoản GitHub** (nếu chưa có) và gửi **username** cho BTC để được mời vào repo sandbox của đội.
2. **Chấp nhận lời mời** vào repo sandbox qua email hoặc trang thông báo trên GitHub.
3. **Cài Git** (nếu dùng Windows, tải Git for Windows tại https://git-scm.com/download/win và giữ các tùy chọn mặc định). Mở terminal (PowerShell hoặc Git Bash) và chạy:
   ```bash
   git --version
   ```
4. **Cài Visual Studio Code** (https://code.visualstudio.com/).
5. **Cấu hình tên và email cho Git** (dùng **đúng email** của tài khoản GitHub):
   ```bash
   git config --global user.name "Tên Bạn"
   git config --global user.email "email@vidu.com"
   ```
   *(Mẹo: chạy thêm `git config --global core.editor "code --wait"` để Git dùng VS Code thay vì Vim khi cần nhập commit message.)*
6. **Clone thử repo sandbox của đội:**
   ```bash
   git clone <link-repo-sandbox-cua-doi>
   ```
   Nếu hiện cửa sổ đăng nhập GitHub, hãy đăng nhập đúng tài khoản để Git lưu lại thông tin xác thực.
7. **Chuẩn bị thiết bị vào Google Meet:** Vào Meet bằng **laptop**; khuyến khích có thêm **điện thoại hoặc màn hình thứ hai** để vừa xem màn hình demo của Trainer vừa gõ lệnh trên laptop.

### Cổng kiểm tra (1 ngày trước buổi học)
Mentor sẽ nhắn hỏi từng bạn trong đội: **"Bạn đã `git clone` được repo sandbox chưa?"**. Nếu gặp bất kỳ lỗi nào khi cài đặt hoặc đăng nhập, hãy báo ngay cho mentor để được hỗ trợ riêng trước buổi học — tránh mất thời gian thực hành trong giờ học.

---

## B. Phần dành cho BTC, Trainer, Host và Mentor

### 1. Nhân sự buổi học
- **1 Trainer:** Giảng lý thuyết, demo live, hướng dẫn conflict.
- **1 Host (điều phối):** Quản lý Google Meet, tạo và điều phối 3 breakout room, theo dõi chat để ghi nhận ai gõ `kẹt` ở Phần 3 và báo cho mentor tương ứng, nhắc giờ ở phút 40.
- **3 Mentor (mỗi đội 1 người):** Hỗ trợ cổng kiểm tra trước buổi học, hướng dẫn trong breakout room (không gõ thay), kiểm tra đầu ra sau buổi học.

### 2. Checklist chuẩn bị Repo Sandbox
- [ ] Tạo **1 template repo** từ thư mục [`sandbox-template/`](sandbox-template/) (hoặc chạy script [`scripts/setup-sandbox-repos.ps1`](scripts/setup-sandbox-repos.ps1)).
- [ ] Sinh **3 repo sandbox** cho 3 đội, mời các thành viên mỗi đội với quyền **Write**.
- [ ] Kiểm tra đủ thành phần trong mỗi repo:
  - `README.md` (hướng dẫn 3 bài thực hành, link tới `CHEATSHEET.md`)
  - `members/.gitkeep`
  - `practice/motto-1.txt` đến `motto-4.txt`
  - `.github/pull_request_template.md`
  - `.github/ISSUE_TEMPLATE/task.md`
  - **4 Issue tạo sẵn:** `"Bài 1: tạo file giới thiệu cho <tên>"`, assign sẵn mỗi người 1 Issue.
- [ ] **Cài đặt repo:**
  - Chỉ cho phép **Squash merge** (tắt Merge commit và Rebase merge).
  - Bật **Automatically delete head branches** (tự xóa branch sau merge).
  - **Để repo ở chế độ `Public`** (không chứa thông tin nhạy cảm) để bật được **Branch protection** cho `main` (yêu cầu Pull Request + ít nhất 1 approval) trên gói GitHub Free cho tổ chức.
  > **Lưu ý cho repo sản phẩm thật (private):** GitHub Free cho tổ chức chỉ hỗ trợ protected branch trên repo public; repo private cần gói Team trở lên. Do đó với repo sản phẩm private (nếu dùng gói Free), đội sẽ không có khóa kỹ thuật này và cần dựa vào kỷ luật (5 luật của đội) cùng việc mentor kiểm tra lịch sử commit.

### 3. Checklist chuẩn bị Demo & Google Meet
- [ ] Trainer chạy thử toàn bộ kịch bản Phần 3–6 trên một repo sandbox riêng trước buổi học.
- [ ] Trainer tạo sẵn tình huống conflict trên repo demo (hoặc chạy [`scripts/setup-conflict-demo.ps1`](scripts/setup-conflict-demo.ps1)).
- [ ] Trainer mở sẵn [Slide trình bày](slides/index.html) trên trình duyệt để chia sẻ màn hình.
- [ ] Host bật quyền **chia sẻ màn hình cho tất cả thành viên** (để học viên share màn hình khi nhờ mentor gỡ lỗi).
- [ ] Host tạo sẵn **3 breakout room** theo 3 đội trên Google Meet.
- [ ] Mentor và Host tải/in sẵn [Bảng lỗi thường gặp](troubleshooting.md).
