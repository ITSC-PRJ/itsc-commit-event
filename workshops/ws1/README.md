# WS1 · Workshop Git và GitHub Workflow (60 phút)

Bộ tài liệu, slide, repo sandbox và ví dụ dự án thật cho buổi workshop **Git và GitHub Workflow** (12 thành viên, 3 đội × 4 người, 60 phút online trên Google Meet).

## Liên kết các repo thực hành

| Repo | Mục đích | Đường dẫn |
|---|---|---|
| Template Sandbox | Mẫu gốc cho các đội thực hành | https://github.com/ITSC-PRJ/ws1-sandbox-template |
| Sandbox Đội 1 | Thực hành Bài 1 & Bài 3 của Đội 1 | https://github.com/ITSC-PRJ/ws1-sandbox-team-1 |
| Sandbox Đội 2 | Thực hành Bài 1 & Bài 3 của Đội 2 | https://github.com/ITSC-PRJ/ws1-sandbox-team-2 |
| Sandbox Đội 3 | Thực hành Bài 1 & Bài 3 của Đội 3 | https://github.com/ITSC-PRJ/ws1-sandbox-team-3 |
| Demo của Trainer | Chứa PR mẫu, review comment & các tình huống conflict thật | https://github.com/zoeisflying/ws1-trainer-demo |

## Tài liệu cho Trainer, Host và Mentor

| Tài liệu | Mục đích |
|---|---|
| [Giáo án & kịch bản chi tiết (60 phút)](lesson-plan.md) | Mục tiêu, quy ước workflow, lịch trình 7 phần, kịch bản từng phút, phương án trễ giờ & kiểm tra sau buổi |
| [Bài giảng chuyên sâu: PR & Merge Conflict thực tế](pr-and-conflict-deep-dive.md) | Ví dụ dự án thật (Next.js + TypeScript): PR chuẩn vs PR tệ, review 4 bước, 3 tình huống conflict thật & bài tập |
| [Slide trình bày tương tác (HTML)](slides/index.html) | Mở trực tiếp trên trình duyệt để chia sẻ màn hình (gồm sơ đồ 4 vùng Git, workflow 8 bước, quiz nhanh, minh họa conflict) |
| [Slide chuyên sâu: PR & Conflict dự án thật (HTML)](slides/pr-conflict-real-world.html) | Slide kèm quiz tương tác cho phần PR review và 3 tình huống merge conflict thực tế |
| [Hướng dẫn chuẩn bị trước buổi học](setup-guide.md) | Checklist cho học viên (trước 1 ngày), cổng kiểm tra của mentor, checklist Trainer/Host & cấu hình Meet/GitHub |
| [Bảng lỗi thường gặp & cách xử lý](troubleshooting.md) | Tra cứu nhanh cho Mentor & Host khi học viên gặp lỗi |
| [Script tự động hóa GitHub (`gh` CLI)](scripts/README.md) | Tự động tạo 3 repo sandbox, 4 Issue Bài 1, branch protection, PR conflict & bộ ví dụ dự án thật |

## Tài liệu & Template cho Học viên

| Tài liệu | Mục đích |
|---|---|
| [Thư mục Template Repo Sandbox](sandbox-template/) | Nội dung gốc để đẩy lên GitHub làm template repo cho 3 đội (`README.md`, `members/.gitkeep`, `practice/motto-1..4.txt`, template Issue/PR) |
| [Cheat sheet lệnh Git & 5 luật của đội](cheatsheet.md) | Bảng lệnh theo thứ tự workflow để gửi học viên sau buổi học |

---

## Tài nguyên phụ trợ (Trang mẫu ban đầu)

Thư mục [`starter/`](starter/) chứa trang HTML/JS mẫu được kiểm tra bởi [workflow CI](../../.github/workflows/ws1.yml) (`node scripts/check.mjs`).
