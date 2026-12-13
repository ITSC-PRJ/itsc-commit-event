# GitHub workflow cho nhóm bốn người

## 1. Nhận Issue

Khi mới nhận repo, cả bốn bạn xác nhận vào Issue môi trường BTC đã mở. Các bước dưới đây dùng cho phần việc tiếp theo trong repo đội. Nếu đã có Issue được giao, mở Issue đó và đọc tiêu chí hoàn thành. Khi cần ghi nhận một việc mới, tạo Issue từ Feature, Bug Report hoặc Task. Mô tả mục tiêu, phạm vi và tiêu chí kiểm tra được; chọn một assignee chính. Các thành viên trao đổi để tránh cùng sửa một file khi không cần thiết. Chọn một đồng đội khác làm reviewer, luân phiên giữa các công việc.

## 2. Tạo branch từ main mới nhất

Trong PowerShell, khi `git status` cho thấy không còn thay đổi chưa xử lý:

```powershell
git switch main
git pull --ff-only origin main
git switch -c feature/cap-nhat-phan-cong
```

Đây là ví dụ thay đổi tài liệu. Với tính năng, dùng `feature/<ten-tinh-nang>`; với lỗi, dùng `fix/<ten-loi>`. Không gõ nguyên dấu `<...>` vào tên branch. Nếu pull báo lỗi hoặc lịch sử bị lệch, hỏi mentor trước khi sửa lịch sử.

## 3. Sửa và commit

Ví dụ cập nhật bảng phân công trong README:

```powershell
git status
git diff
git add README.md
git diff --cached
git commit -m "docs: cap nhat phan cong thanh vien"
git push -u origin feature/cap-nhat-phan-cong
```

Chỉ stage file mình định gửi. Đọc diff, kiểm tra secret và file không liên quan trước khi commit. Với mã sản phẩm, dùng các bước kiểm tra của stack đã duyệt.

## 4. Mở Pull Request

Trên repo đội, chọn Compare & pull request hoặc Pull requests → New pull request. Base là `main`, compare là branch của mình. Điền template, ghi `Closes #12` với số Issue thật, mô tả cách kiểm tra rồi yêu cầu một đồng đội review. Dùng Draft nếu còn đang làm.

Reviewer đọc diff, đối chiếu tiêu chí nghiệm thu và kiểm tra thay đổi. Nếu cần sửa, tác giả commit/push tiếp trên cùng branch; không cần tạo PR mới. Sau thay đổi đáng kể, yêu cầu review lại.

## 5. Merge và đồng bộ

Chỉ merge khi có ít nhất một đồng đội khác approve, không còn conflict và đạt [checklist review của đội](team-resources/contributing.md). Đề xuất dùng Squash and merge. Sau merge, xóa branch trên GitHub rồi cập nhật local:

```powershell
git switch main
git pull --ff-only origin main
```

Ghi link PR đã merge vào bảng tiến độ. Branch local có thể giữ lại trong giai đoạn mới học; không cần ép xóa branch nếu Git cảnh báo do squash merge.

## 6. Xử lý conflict

Tác giả PR phối hợp với người sửa phần liên quan. Khi working tree sạch, tại branch của PR:

```powershell
git fetch origin
git merge origin/main
```

Nếu có conflict:

1. Mở các file Git báo lỗi. Đọc cả hai thay đổi và trao đổi để chọn kết quả đúng; không chọn Accept All một cách máy móc.
2. Sửa nội dung cuối cùng, bỏ marker `<<<<<<<`, `=======`, `>>>>>>>`.
3. Đọc diff, kiểm tra lại hành vi và stage từng file đã giải quyết bằng `git add ten-file`.
4. Chạy `git commit`, rồi `git push` và yêu cầu review lại.

Nếu chưa biết cách giải quyết, có thể dùng `git merge --abort` khi merge đang dở để quay lại trước merge rồi nhờ mentor. Không dùng `reset --hard` hoặc force push để chữa conflict.

## Theo dõi đóng góp

Mỗi thành viên cần ít nhất một PR đã merge ở Checkpoint 1 và hai PR hợp lệ ở Checkpoint 2. Tổng cộng một đội bốn người cần tối thiểu tám PR, đồng thời từng người đều đạt yêu cầu. Lọc trên tab Pull requests bằng `is:pr is:merged author:USERNAME base:main` và đối chiếu link trong [bảng tiến độ](team-resources/team-progress.md).

Issue đã đóng hoặc commit trên nhánh chưa merge không thay thế PR đã merge. PR mẫu/onboarding không mặc nhiên được công nhận; BTC xác nhận tính hợp lệ. Mentor hỗ trợ đánh giá đóng góp thực chất, không chỉ đếm PR.
