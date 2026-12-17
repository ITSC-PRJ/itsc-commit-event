# Hướng dẫn dùng script thiết lập GitHub cho Workshop

Yêu cầu: đã cài [GitHub CLI (`gh`)](https://cli.github.com/) và đăng nhập bằng `gh auth login` với tài khoản có quyền Admin trên tổ chức/repo.

## Bước 1: Tạo Template Repo trên GitHub

1. Tạo một repo **public** trên GitHub (ví dụ `ITSC-PRJ/ws1-sandbox-template`).
2. Đẩy toàn bộ nội dung thư mục [`../sandbox-template/`](../sandbox-template/) lên nhánh `main` của repo đó:
   ```powershell
   git subtree push --prefix=workshops/ws1/sandbox-template https://github.com/<org>/ws1-sandbox-template.git main
   ```
3. Vào **Settings → General**, tick **Template repository**.

## Bước 2: Sinh & cấu hình 3 repo sandbox cho 3 đội

### Trường hợp A: Đã có danh sách thành viên (username + tên hiển thị)
Chạy [`setup-sandbox-repos.ps1`](setup-sandbox-repos.ps1) cho từng đội:

```powershell
.\setup-sandbox-repos.ps1 `
    -Owner "ITSC-PRJ" `
    -RepoName "ws1-sandbox-team-1" `
    -TemplateRepo "ITSC-PRJ/ws1-sandbox-template" `
    -Members @(
        @{ Username = "github-user-1"; DisplayName = "Tên Thành Viên 1" },
        @{ Username = "github-user-2"; DisplayName = "Tên Thành Viên 2" },
        @{ Username = "github-user-3"; DisplayName = "Tên Thành Viên 3" },
        @{ Username = "github-user-4"; DisplayName = "Tên Thành Viên 4" }
    )
```

### Trường hợp B: Chưa có danh sách username/tên thành viên
Dùng cờ `-CreatePlaceholderIssues` để tạo sẵn repo, cấu hình và 4 Issue chưa assign (`Thành viên 1` → `4`):

```powershell
.\setup-sandbox-repos.ps1 -Owner "ITSC-PRJ" -RepoName "ws1-sandbox-team-1" -TemplateRepo "ITSC-PRJ/ws1-sandbox-template" -CreatePlaceholderIssues
```

Script tự động thực hiện:
- Tạo repo public từ template.
- Bật **Squash merge only** và **Automatically delete head branches**.
- Mời 4 thành viên với quyền **Write** (nếu truyền `-Members`).
- Tạo sẵn **4 Issue Bài 1**.
- Bật **Branch protection** cho `main` (yêu cầu PR + 1 approval).

## Bước 3: Tạo sẵn PR conflict đơn giản cho Trainer (Phần 6)

Trên repo demo riêng của Trainer (tạo từ template trên):

```powershell
.\setup-conflict-demo.ps1 -Repo "zoeisflying/ws1-trainer-demo"
```

## Bước 4: Dựng ví dụ dự án thật (Next.js + TypeScript, chuẩn template & skills)

Chạy [`setup-realworld-demo.ps1`](setup-realworld-demo.ps1) trên repo demo của Trainer để tạo sẵn thư mục `demo-app/`, các Issue theo mẫu `feature.yml`, PR theo `PULL_REQUEST_TEMPLATE.md`, inline review theo skill `vibe-code-review`, PR xấu (`update-code`) và 3 tình huống conflict thực tế:

```powershell
.\setup-realworld-demo.ps1 -Repo "zoeisflying/ws1-trainer-demo"
```
