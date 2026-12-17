# Bảng lỗi thường gặp và cách xử lý (Dành cho Mentor & Host)

> **Nguyên tắc chung:** Luôn bảo học viên chạy `git status` và gửi ảnh chụp (hoặc copy kết quả) trước khi sửa bất cứ thứ gì.

| Triệu chứng | Nguyên nhân | Cách xử lý |
|---|---|---|
| `git` không được nhận diện | Chưa cài Git, hoặc mở terminal trước khi cài | Cài Git, đóng và mở lại terminal, chạy `git --version` |
| `"Please tell me who you are"` khi commit | Chưa cấu hình tên và email | Chạy `git config --global user.name "Tên"` và `git config --global user.email "email"` |
| Lỗi `403`, `Permission denied` hoặc `Repository not found` | Chưa chấp nhận lời mời vào repo, hoặc đăng nhập nhầm tài khoản GitHub | Kiểm tra lời mời qua email/GitHub; đăng nhập đúng tài khoản; xóa thông tin đăng nhập GitHub cũ trong Credential Manager (Windows) / Keychain (macOS) rồi thử lại |
| `fatal: not a git repository` | Terminal đang ở sai thư mục (ngoài thư mục repo) | `cd` vào đúng thư mục repo, hoặc mở VS Code đúng thư mục repo rồi mở Terminal bên trong VS Code |
| Push lên `main` bị từ chối | Đúng luật bảo vệ nhánh `main`, bạn đang đứng ở `main` | Tạo branch mới `git switch -c <tên-branch>` rồi push branch đó. Nếu đã lỡ commit trên `main` local, **nhờ mentor** đưa `main` local về đúng trạng thái, đừng tự dùng `git reset --hard` |
| `"The current branch has no upstream branch"` | Lần push đầu tiên của branch mới | Chạy `git push -u origin <tên-branch>` (Git in sẵn lệnh này ngay trong thông báo lỗi) |
| Push bị từ chối với chữ `fetch first` hoặc `non-fast-forward` | Trên GitHub có commit mới mà máy bạn chưa có | Chạy `git pull`, rồi push lại; nếu báo conflict thì xử lý theo Phần 6 |
| Không thấy nút **Compare & pull request** | Chưa push branch lên GitHub, hoặc banner đã biến mất | Vào tab **Pull requests** → bấm **New pull request** → chọn `base: main`, `compare: <branch của mình>` |
| Đã sửa file nhưng PR không thấy thay đổi | Chưa `git add` hoặc chưa `git commit`, hoặc sửa nhầm branch | Chạy `git status` và `git log --oneline`, kiểm tra đúng branch, rồi `git add`, `git commit`, `git push` lại |
| Lỡ `git add` file không muốn đưa lên | Dùng `git add .` mà không kiểm tra trước | **Trước khi commit:** `git restore --staged <file>`. **Nếu đã lỡ push file chứa API key/mật khẩu:** báo mentor ngay và **đổi key** vì lịch sử Git vẫn giữ bản cũ |
| Cửa sổ lạ (Vim) hiện ra khi commit hoặc merge | Git mở trình soạn thảo mặc định để nhập message | Bấm `Esc`, gõ `:wq` rồi `Enter` để lưu. Có thể cấu hình trước `git config --global core.editor "code --wait"` để dùng VS Code |
| Dấu `<<<<<<<` vẫn còn trong file đã commit | Quên xóa hết các dòng đánh dấu conflict | Mở lại file, sửa thành nội dung cuối cùng, xóa sạch `<<<<<<<`, `=======`, `>>>>>>>`, rồi `git add`, `git commit` và `git push` bổ sung lên cùng branch |
