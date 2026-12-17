# Cheat sheet lệnh Git · Workshop Git & GitHub Workflow

> Gửi cho học viên sau buổi học. Dùng theo thứ tự của vòng workflow 8 bước.

## Bảng lệnh Git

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

## 5 luật của đội

1. **Không push thẳng lên `main`.**
2. **`git pull` trên `main` trước khi tạo branch mới.**
3. **Một Issue, một branch, một PR.**
4. **PR nhỏ và luôn có người khác review.**
5. **Kẹt thì hỏi sớm** kèm ảnh chụp lỗi, lệnh vừa gõ và kết quả `git status`.
