# Cheat sheet lệnh Git · Workshop Git & GitHub Workflow

Dùng theo thứ tự của vòng workflow 8 bước. Khi bối rối ở bất kỳ bước nào, chạy `git status` trước.

## Bảng lệnh Git theo quy trình

| Việc cần làm | Lệnh |
|---|---|
| Lấy repo về máy lần đầu | `git clone <link repo>` |
| Chuyển sang `main` và lấy code mới | `git switch main` rồi `git pull` |
| Tạo branch mới và chuyển sang | `git switch -c <loại>/<số issue>-<mô tả>` |
| Xem đang ở branch nào, file nào đã đổi | `git status` |
| Đưa file vào staging | `git add <tên file>` |
| Bỏ file khỏi staging | `git restore --staged <tên file>` |
| Commit | `git commit -m "<loại>: <mô tả>"` |
| Xem lịch sử ngắn gọn | `git log --oneline` |
| Push branch lần đầu | `git push -u origin <tên-branch>` |
| Push các lần sau | `git push` |
| Lấy `main` mới vào branch đang làm | `git switch main`, `git pull`, `git switch <tên-branch>`, `git merge main` |
| Sau khi PR đã merge | `git switch main` rồi `git pull` |
| Xem danh sách branch | `git branch` |

---

## Quy ước đặt tên nhanh

- **Loại (`<loại>`):** `feat` (tính năng), `fix` (sửa lỗi), `docs` (tài liệu), `chore` (cấu hình/dọn dẹp)
- **Tên branch:** `<loại>/<số issue>-<mô tả-không-dấu>` — ví dụ: `feat/12-form-tao-su-kien`
- **Commit message:** `<loại>: <mô tả ngắn>` — ví dụ: `feat: thêm form tạo sự kiện`
- **Không đưa lên repo:** `.env`, API key, mật khẩu, `node_modules/`, thư mục build.

---

## 5 luật của đội

1. **Không push thẳng lên `main`.**
2. **`git pull` trên `main` trước khi tạo branch mới.**
3. **Một Issue, một branch, một PR** (mô tả PR có `Closes #<số issue>`).
4. **PR nhỏ và luôn có người khác review** (ít nhất 1 Approve trước khi Squash and merge).
5. **Kẹt thì hỏi sớm:** gửi vào nhóm chat đội ảnh chụp lỗi, lệnh vừa gõ và kết quả `git status`.
