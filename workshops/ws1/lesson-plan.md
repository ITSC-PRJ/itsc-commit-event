# Giáo án Workshop Git và GitHub Workflow (60 phút)

- **Đối tượng:** 12 thành viên newbie (3 đội × 4 người), hầu hết chưa dùng Git.
- **Hình thức:** 60 phút online trên Google Meet, thực hành theo đội trong breakout room (mỗi đội 1 mentor).
- **Phạm vi:** GitHub Flow thực chiến (không đi sâu vào `rebase`, `cherry-pick` hay Git Flow nhiều nhánh).

---

## 1. Mục tiêu và đầu ra

Sau 60 phút, mỗi thành viên tự làm được một vòng **GitHub Flow** hoàn chỉnh: nhận Issue → tạo branch → commit → mở Pull Request → review PR của bạn khác → merge vào `main` (đây cũng là quy trình thể lệ cuộc thi yêu cầu, tối thiểu 2 PR merged/người).

**Đầu ra bắt buộc cuối buổi cho mỗi bạn:**
- [ ] **1 PR đã merge** trên repo sandbox, có liên kết với Issue (`Closes #<số>`).
- [ ] **Ít nhất 1 lần review PR** của một bạn khác trong đội.
- [ ] **Hiểu cách đọc dấu hiệu conflict** (`<<<<<<<`, `=======`, `>>>>>>>`) và biết hỏi ai khi gặp conflict.
- [ ] **Biết việc tiếp theo:** mở PR đầu tiên trên repo thật của đội (Bài 2, hạn trong 3 ngày).

---

## 2. Quy ước workflow của các đội

| Hạng mục | Quy ước | Ví dụ |
|---|---|---|
| **Nhánh chính** | `main` luôn chạy được; **không** commit hay push trực tiếp lên `main` | — |
| **Issue** | 1 việc = 1 Issue, có người phụ trách, tiêu đề bắt đầu bằng động từ, có tiêu chí hoàn thành | `Thêm form tạo sự kiện` |
| **Tên branch** | `<loại>/<số issue>-<mô tả ngắn không dấu>`; loại gồm `feat`, `fix`, `docs`, `chore` | `feat/12-form-tao-su-kien` |
| **Commit message** | `<loại>: <mô tả ngắn>`, mỗi commit làm một việc nhỏ | `feat: thêm form tạo sự kiện` |
| **Pull Request** | 1 PR = 1 Issue; tiêu đề giống commit; mô tả theo template gồm `Closes #<số issue>`, thay đổi gì, cách kiểm tra, ảnh chụp nếu có giao diện | `Closes #12` |
| **Kích thước PR** | Nhỏ để người review đọc xong trong ~15 phút; PR quá lớn thì tách thành nhiều Issue *(gợi ý)* | — |
| **Review** | Ít nhất 1 thành viên khác (không phải tác giả) **Approve** trước khi merge; review trong vòng 24 giờ *(gợi ý)*; góp ý cụ thể, nêu lý do | — |
| **Merge** | Tác giả bấm **Squash and merge** sau khi được Approve và đã sửa xong góp ý; xóa branch sau khi merge | — |
| **Trước khi làm việc mới** | `git switch main` rồi `git pull` để lấy code mới nhất, sau đó mới tạo branch | — |
| **Không đưa lên repo** | File `.env`, API key, mật khẩu, thư mục `node_modules` và file build | — |

---

## 3. Lịch trình 60 phút

| Phút | Phần | Ai làm gì | Hình thức |
|---|---|---|---|
| **0–5** | 1. Mở đầu | Trainer nêu vì sao cần workflow và đích đến của buổi học | Cả lớp |
| **5–12** | 2. Mô hình tư duy | Trainer giải thích repo, commit, branch, PR và 4 vùng của Git | Cả lớp |
| **12–27** | 3. Demo một vòng workflow | Trainer làm từ Issue đến mở PR, học viên gõ theo từng lệnh | Cả lớp |
| **27–45** | 4. Thực hành Bài 1 | Mỗi bạn tự làm một vòng và mở PR; mentor đi kèm | Breakout room theo đội |
| **45–52** | 5. Review chéo và merge | Mỗi bạn review PR của một bạn khác, sau đó tác giả merge | Breakout room theo đội |
| **52–58** | 6. Conflict | Trainer tạo và giải quyết một conflict, học viên quan sát | Cả lớp |
| **58–60** | 7. Chốt và bài về nhà | Trainer tổng kết, giao bài mở PR đầu tiên trên repo thật | Cả lớp |

> **Phương án dự phòng khi bị trễ giờ:** Nếu buổi học bị trễ, Trainer **cắt Phần 6 xuống còn 3 phút** và chỉ giữ bước nhận biết dấu hiệu conflict (vì Bài 3 ở nhà đã có phần tự luyện). **Tuyệt đối không cắt Phần 4 (Thực hành) và Phần 5 (Review chéo).**

---

## 4. Kịch bản chi tiết từng phần

> Trainer đọc toàn bộ kịch bản và chạy thử một lần trên repo riêng trước buổi học. Có thể mở [Slide trình bày](slides/index.html) để chiếu trực tiếp trong Phần 1, 2, 6, 7.

### Phần 1 (Phút 0–5): Mở đầu
- **Nói:** Một dự án 4 người mà gửi file qua Zalo thì sẽ ghi đè lên nhau, không ai biết ai đã sửa gì và không quay lại được bản cũ. Git ghi lại lịch sử, GitHub là nơi chung của cả nhóm, còn workflow là luật chơi để mọi người không giẫm chân nhau. Cuối buổi mỗi bạn sẽ có 1 PR đã merge, và thể lệ cuộc thi yêu cầu mỗi người tối thiểu 2 PR.
- **Làm:** Mở một PR đã merge sẵn trên repo của Trainer để học viên thấy đích đến (Issue được liên kết, người review, nhãn `Merged`).
- **Kiểm tra nhanh:** Hỏi cả lớp gõ **`ok`** vào chat nếu đã clone được repo sandbox. Host ghi nhận bạn nào chưa được để mentor hỗ trợ ngay khi vào breakout.

### Phần 2 (Phút 5–12): Mô hình tư duy
Dùng [Slide 2–4](slides/index.html) với sơ đồ đơn giản, **chưa dùng lệnh** ở phần này:
- **Repo:** Thư mục dự án kèm toàn bộ lịch sử thay đổi.
- **Commit:** Một ảnh chụp có tên của dự án tại một thời điểm, kèm lời mô tả bạn đã làm gì.
- **Branch:** Bản nháp riêng để bạn làm việc mà không đụng vào bản chính `main`.
- **Remote (`origin`):** Bản trên GitHub; máy bạn là bản **local**.
- **Pull Request:** Lời đề nghị gộp branch của bạn vào `main`, kèm chỗ để đồng đội xem và góp ý.
- *Ví dụ dễ hiểu:* Làm bài nhóm trên Google Docs — branch là bản nháp riêng của bạn, PR là gửi bản nháp cho nhóm duyệt, merge là chép vào bản chính.
- **4 vùng của Git:** Thư mục làm việc (Working Directory) → `git add` đưa vào vùng Staging → `git commit` chụp vào Repo Local → `git push` gửi lên GitHub (`git pull` lấy về).
- **Vòng workflow 8 bước:** (1) Mở Issue → (2) Tạo branch từ `main` mới nhất → (3) Sửa file & commit → (4) Push branch lên GitHub → (5) Mở Pull Request → (6) Đồng đội review → (7) Merge vào `main` → (8) Pull `main` về máy.
- **Hỏi nhanh kiểm tra hiểu bài:**
  1. *"Sau khi sửa file nhưng chưa `git add`, file đang ở vùng nào?"* (Thư mục làm việc / Working Directory)
  2. *"Ai là người bấm merge?"* (Tác giả PR, sau khi có đồng đội Approve)

### Phần 3 (Phút 12–27): Demo một vòng workflow
Trainer chia sẻ màn hình và làm chậm, học viên gõ theo trên máy mình trong repo sandbox của đội.
- **Nhịp độ:** Sau mỗi **3 bước**, Trainer dừng **20 giây** để học viên gõ **`ok`** hoặc **`kẹt`** vào chat. Host ghi lại ai kẹt và báo mentor để xử lý riêng ở Phần 4.
- **Lưu ý:** Nếu học viên quen giao diện, chỉ cách làm bước 5–10 bằng tab Source Control của VS Code **một lần duy nhất**, không dạy song song hai cách suốt buổi để tránh loãng.

| # | Trainer làm | Lệnh hoặc thao tác | Ý cần nói |
|---|---|---|---|
| 1 | Mở Issue được giao trên GitHub, đọc yêu cầu | Tab **Issues**, nhớ số Issue (ví dụ `#1`) | Mọi việc bắt đầu từ một Issue |
| 2 | Cập nhật `main` | `git switch main` rồi `git pull` | Luôn lấy code mới nhất trước khi làm |
| 3 | Tạo branch | `git switch -c docs/1-gioi-thieu-trainer` | `-c` là tạo mới và chuyển sang luôn; tên theo quy ước |
| 4 | Tạo `members/<username>.md` trong VS Code, viết 3 dòng giới thiệu | VS Code | Chỉ sửa file của mình để không đụng ai |
| 5 | Xem trạng thái | `git status` | File mới đang ở trạng thái `untracked`; lệnh này dùng bất cứ lúc nào bối rối |
| 6 | Đưa file vào staging | `git add members/<username>.md` | Chỉ định rõ file để không lỡ đưa file rác lên |
| 7 | Xem lại trạng thái | `git status` | File đã chuyển sang trạng thái sẵn sàng để commit |
| 8 | Commit | `git commit -m "docs: thêm giới thiệu của <tên>"` | Message theo quy ước `<loại>: <mô tả>` |
| 9 | Xem lịch sử | `git log --oneline` | Commit vừa tạo nằm trên cùng |
| 10 | Push | `git push -u origin docs/1-gioi-thieu-trainer` | `-u` chỉ cần ở lần push đầu tiên của branch; các lần sau chỉ cần `git push` |
| 11 | Mở PR | Bấm **Compare & pull request**; điền tiêu đề, mô tả có `Closes #1`, chọn **Reviewer** | `Closes #1` sẽ tự đóng Issue khi PR được merge |
| 12 | Xem trang PR | Tab **Conversation** và **Files changed** | Nơi đồng đội sẽ đọc và góp ý |

### Phần 4 (Phút 27–45): Thực hành Bài 1 (Breakout room theo đội)
Host chuyển mọi người vào 3 breakout room theo đội. Mỗi bạn nhận 1 Issue đã giao sẵn và tự làm đủ bước đến khi mở được PR.

**4 yêu cầu kiểm tra trước khi chuyển sang review:**
1. Tên branch đúng quy ước (`docs/<số>-gioi-thieu-<ten>`).
2. Commit message đúng quy ước (`docs: ...`).
3. Mô tả PR có dòng `Closes #<số Issue>`.
4. PR đã chọn 1 bạn trong đội làm **Reviewer**.

**Vai trò Mentor & Mốc thời gian:**
- Mentor **không làm hộ**, chỉ gợi ý bằng câu hỏi (*"Bạn đang ở branch nào? Chạy `git status` xem nào"*) và yêu cầu share màn hình khi cần. Bạn nào báo **`kẹt`** ở Phần 3 được ưu tiên hỗ trợ trước.
- **Phút 35:** Mentor kiểm tra bao nhiêu bạn đã push được branch.
- **Phút 40:** Host nhắn thông báo còn 5 phút. Bạn xong sớm có thể hướng dẫn bạn khác bằng lời, **không gõ thay**.

### Phần 5 (Phút 45–52): Review chéo và merge (Breakout room theo đội)
1. **Hướng dẫn review (1 phút):** Mở PR được giao → tab **Files changed** → di chuột lên dòng cần góp ý bấm `+` → **Review changes** → chọn `Approve`, `Comment` hoặc `Request changes` → **Submit review**.
2. **Xoay vòng review:** Trong đội 4 người: **A review B → B review C → C review D → D review A**.
3. **Một vòng "góp ý và sửa" bắt buộc:** Mentor chọn **1 cặp** trong đội làm đủ vòng sau (3 cặp còn lại `Approve` luôn):
   - Reviewer để lại ít nhất 1 góp ý cụ thể (ví dụ *"Thêm một dòng về sở thích"*) và chọn **Request changes**.
   - Tác giả sửa file trên **cùng branch**, `git add`, `git commit`, `git push` (PR tự cập nhật, không mở PR mới).
   - Reviewer đọc lại và bấm **Approve**.
4. **Merge:** Sau khi được Approve, tác giả bấm **Squash and merge** → **Delete branch**. Cuối cùng mỗi người chạy `git switch main` rồi `git pull` để thấy file của các bạn khác về máy. Issue tự đóng nhờ `Closes #n`.

### Phần 6 (Phút 52–58): Conflict (Cả lớp)
*(Chuẩn bị trước buổi học trên repo demo của Trainer: `practice/motto.txt` có 1 dòng; 2 branch `practice/a` và `practice/b` sửa cùng dòng đó; PR `practice/a` đã merge, PR `practice/b` đang báo conflict. Xem [script tạo sẵn demo](scripts/setup-conflict-demo.ps1).)*

1. **Cho thấy vấn đề (1 phút):** Mở PR của `practice/b`, GitHub báo branch có conflict. Giải thích: hai người cùng sửa một dòng, Git không tự biết giữ bên nào.
2. **Lấy `main` mới vào branch (1 phút):** Chạy `git switch main`, `git pull`, `git switch practice/b`, rồi `git merge main`. Git báo `CONFLICT` và dừng lại.
3. **Đọc dấu hiệu conflict (2 phút):** Mở file trong VS Code, chỉ rõ 3 phần:
   - `<<<<<<< HEAD` (phiên bản của branch bạn)
   - `=======` (dòng ngăn cách)
   - `>>>>>>> main` (phiên bản từ `main`)
   - Chỉ các nút `Accept Current`, `Accept Incoming`, `Accept Both` trong VS Code; chọn hoặc sửa tay thành nội dung cuối cùng và **xóa hết các dòng dấu**.
4. **Hoàn tất (1 phút):** `git add practice/motto.txt`, `git commit` (giữ message mặc định), `git push`. Quay lại GitHub thấy PR hết báo conflict.
5. **Phòng tránh (1 phút):** Issue nhỏ, PR nhỏ, `git pull` thường xuyên, báo vào nhóm chat khi sắp sửa file chung. Khi không chắc giữ đoạn nào thì **hỏi người viết đoạn còn lại**, đừng tự xóa code của bạn.

### Phần 7 (Phút 58–60): Chốt và bài về nhà
- **Nhắc lại 5 luật của đội:**
  1. Không push thẳng lên `main`.
  2. `git pull` trên `main` trước khi tạo branch mới.
  3. Một Issue, một branch, một PR.
  4. PR nhỏ và luôn có người khác review.
  5. Kẹt thì hỏi sớm: gửi ảnh chụp lỗi, lệnh vừa gõ và kết quả `git status` vào nhóm chat đội.
- **Giao bài về nhà:** Bài 2 (mở PR đầu tiên trên repo thật của đội trong 3 ngày) và Bài 3 (tự luyện conflict trên `practice/motto-<số>.txt`).
- **Thu thập phản hồi nhanh:** Xin mỗi bạn gõ vào chat **bước nào còn chưa chắc nhất** để Trainer ưu tiên giải đáp trong nhóm.

---

## 5. Kiểm tra sau buổi học (Mentor)

Mentor mở tab **Pull requests** của repo sandbox đội mình và kiểm tra:
- [ ] Có đủ **4 PR đã merge**.
- [ ] Mỗi PR có ít nhất **1 Approve** từ thành viên khác.
- [ ] Có đủ **4 Issue đã đóng**.
- [ ] Bạn nào chưa đạt được mentor hỗ trợ riêng hoàn tất **trước khi bắt đầu Bài 2** trên repo thật.
