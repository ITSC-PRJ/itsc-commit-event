# Workshop Git & GitHub Workflow · Repo Sandbox

Chào mừng bạn đến với repo sandbox của đội! Đây là nơi thực hành quy trình **GitHub Flow** trước khi làm việc trên repo sản phẩm thật.

> 📌 **Tài liệu tra cứu nhanh:** Xem [Cheat sheet lệnh Git & 5 luật của đội](CHEATSHEET.md) bất cứ lúc nào bạn quên lệnh.

---

## Quy ước nhanh của đội

- **Nhánh chính (`main`):** Luôn chạy được, **không** commit hoặc push trực tiếp lên `main`.
- **Tên branch:** `<loại>/<số issue>-<mô tả ngắn không dấu>` (ví dụ: `docs/1-gioi-thieu-an`, `feat/12-form-tao-su-kien`). Loại gồm: `feat`, `fix`, `docs`, `chore`.
- **Commit message:** `<loại>: <mô tả ngắn>` (ví dụ: `docs: thêm giới thiệu của An`).
- **Pull Request:** 1 PR = 1 Issue, mô tả có `Closes #<số issue>`, chọn ít nhất 1 đồng đội làm **Reviewer**.
- **Merge:** Đợi ít nhất 1 **Approve** → Tác giả bấm **Squash and merge** → **Delete branch** → `git switch main && git pull`.

---

## 3 Bài thực hành

### Bài 1: Giới thiệu bản thân (Làm trong buổi · 18 phút)

**Mục tiêu:** Tự đi hết 1 vòng GitHub Flow hoàn chỉnh (Issue → Branch → Commit → Push → PR → Review chéo → Merge).

1. Vào tab **Issues**, mở Issue **"Bài 1: tạo file giới thiệu cho \<tên bạn\>"** đã được giao sẵn và nhớ **số Issue** (ví dụ `#1`).
2. Cập nhật `main` và tạo branch mới:
   ```bash
   git switch main
   git pull
   git switch -c docs/<số-issue>-gioi-thieu-<ten-khong-dau>
   ```
3. Mở VS Code, tạo file `members/<username>.md` (dùng đúng GitHub username của bạn) và viết 3 dòng giới thiệu (tên, vai trò dự kiến, sở thích/kỳ vọng).
4. Kiểm tra, stage, commit và push:
   ```bash
   git status
   git add members/<username>.md
   git status
   git commit -m "docs: thêm giới thiệu của <tên bạn>"
   git push -u origin docs/<số-issue>-gioi-thieu-<ten-khong-dau>
   ```
5. Trên GitHub, bấm **Compare & pull request**:
   - Điền mô tả theo form có sẵn, nhớ sửa `Closes #<số-issue>` thành số Issue thật.
   - Chọn **1 bạn khác trong đội** ở mục **Reviewers** (theo vòng xoay A → B → C → D → A).
6. **Review chéo & Merge:**
   - Mở PR của bạn được giao review → tab **Files changed** → di chuột lên dòng cần góp ý bấm `+` → **Review changes** → chọn **Approve** (hoặc **Request changes** nếu là cặp thực hành vòng góp ý & sửa) → **Submit review**.
   - Khi PR của mình đã được **Approve**, bấm **Squash and merge** → **Delete branch**.
   - Chạy `git switch main` rồi `git pull` để kéo file của các bạn khác về máy.

**Hoàn thành khi:** PR đã `Merged`, Issue tự động `Closed`, và bạn đã review 1 PR của bạn khác.

---

### Bài 2: Mở PR đầu tiên trên repo thật (Về nhà · trong 3 ngày sau buổi học)

**Mục tiêu:** Áp dụng quy trình vừa học vào repo sản phẩm thật của đội.

1. Nhận hoặc tạo Issue trên **repo thật của đội** (không phải repo sandbox này).
2. Tạo branch từ `main` mới nhất.
3. Tạo file `docs/team/<username>.md` giới thiệu tên, vai trò và một điều muốn học trong cuộc thi.
4. Mở PR (có `Closes #<số-issue>`), nhờ 1 bạn trong đội **Approve** và merge.

**Hoàn thành khi:** PR đã `Merged` trên repo thật — đây là **PR thứ 1** trong tối thiểu 2 PR merged theo thể lệ cuộc thi.

---

### Bài 3: Tự tạo và giải quyết Conflict (Về nhà · khuyến khích)

**Mục tiêu:** Làm quen với merge conflict trong môi trường an toàn bằng file `practice/motto-<số>.txt` mang số Issue Bài 1 của bạn (mỗi bạn dùng 1 file riêng để không đụng nhau).

1. Đồng bộ `main`:
   ```bash
   git switch main
   git pull
   ```
2. Tạo branch A, sửa **dòng 1** của `practice/motto-<số>.txt` thành **câu A**, commit, push và mở **PR A**:
   ```bash
   git switch -c practice/<username>-a
   # Sửa dòng 1 file practice/motto-<số>.txt thành câu A
   git add practice/motto-<số>.txt
   git commit -m "chore: thử conflict phương án A"
   git push -u origin practice/<username>-a
   ```
3. Quay về `main`, tạo branch B, sửa **cùng dòng 1** của `practice/motto-<số>.txt` thành **câu B**, commit, push và mở **PR B**:
   ```bash
   git switch main
   git switch -c practice/<username>-b
   # Sửa dòng 1 file practice/motto-<số>.txt thành câu B
   git add practice/motto-<số>.txt
   git commit -m "chore: thử conflict phương án B"
   git push -u origin practice/<username>-b
   ```
4. Nhờ một bạn trong đội **Approve** và bạn merge **PR A** trước.
5. Lúc này **PR B** sẽ báo conflict trên GitHub! Giải quyết conflict trên máy:
   ```bash
   git switch main
   git pull
   git switch practice/<username>-b
   git merge main
   ```
6. Mở `practice/motto-<số>.txt` trong VS Code, xem 3 phần `<<<<<<< HEAD`, `=======`, `>>>>>>> main`, chọn hoặc tự viết nội dung cuối cùng và **xóa sạch các dòng dấu**.
7. Lưu file, hoàn tất merge và push:
   ```bash
   git add practice/motto-<số>.txt
   git commit
   git push
   ```
8. Kiểm tra **PR B** hết báo conflict, nhờ bạn Approve và merge **PR B**.

**Hoàn thành khi:** PR B hết báo conflict và được merge.
