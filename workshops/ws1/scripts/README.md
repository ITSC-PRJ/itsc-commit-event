# Hướng dẫn dùng script thiết lập GitHub cho Workshop

Yêu cầu: đã cài [GitHub CLI (`gh`)](https://cli.github.com/) và đăng nhập bằng `gh auth login` với tài khoản có quyền Admin trên tổ chức/repo.

## Bước 1: Tạo Template Repo trên GitHub

1. Tạo một repo **public** trên GitHub (ví dụ `<org>/ws1-sandbox-template`).
2. Đẩy toàn bộ nội dung thư mục [`../sandbox-template/`](../sandbox-template/) lên nhánh `main` của repo đó.
3. Vào **Settings → General**, tick **Template repository**.

## Bước 2: Sinh & cấu hình 3 repo sandbox cho 3 đội

Chạy [`setup-sandbox-repos.ps1`](setup-sandbox-repos.ps1) cho từng đội (thay `your-org`, tên repo và 4 thành viên thật):

```powershell
.\setup-sandbox-repos.ps1 `
    -Owner "your-org" `
    -RepoName "ws1-sandbox-team-1" `
    -TemplateRepo "your-org/ws1-sandbox-template" `
    -Members @(
        @{ Username = "github-user-1"; DisplayName = "Tên Thành Viên 1" },
        @{ Username = "github-user-2"; DisplayName = "Tên Thành Viên 2" },
        @{ Username = "github-user-3"; DisplayName = "Tên Thành Viên 3" },
        @{ Username = "github-user-4"; DisplayName = "Tên Thành Viên 4" }
    )
```

Script tự động thực hiện:
- Tạo repo public từ template.
- Bật **Squash merge only** và **Automatically delete head branches**.
- Mời 4 thành viên với quyền **Write**.
- Tạo sẵn **4 Issue Bài 1** và assign đúng người.
- Bật **Branch protection** cho `main` (yêu cầu PR + 1 approval).

## Bước 3: Tạo sẵn PR conflict cho Trainer (Phần 6)

Trên repo demo riêng của Trainer (cũng tạo từ template trên):

```powershell
.\setup-conflict-demo.ps1 -Repo "your-org/ws1-trainer-demo"
```
