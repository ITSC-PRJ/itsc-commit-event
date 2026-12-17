<#
.SYNOPSIS
    Thiết lập repo sandbox cho 1 đội (cài đặt squash merge, auto-delete branch,
    branch protection cho main, mời thành viên quyền Write và tạo sẵn 4 Issue Bài 1).

.EXAMPLE
    .\setup-sandbox-repos.ps1 `
        -Owner "your-org" `
        -RepoName "ws1-sandbox-team-1" `
        -TemplateRepo "your-org/ws1-sandbox-template" `
        -Members @(
            @{ Username = "userA"; DisplayName = "Nguyễn Văn A" },
            @{ Username = "userB"; DisplayName = "Trần Thị B" },
            @{ Username = "userC"; DisplayName = "Lê Văn C" },
            @{ Username = "userD"; DisplayName = "Phạm Thị D" }
        )
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$Owner,

    [Parameter(Mandatory = $true)]
    [string]$RepoName,

    [string]$TemplateRepo = "",

    [Parameter(Mandatory = $true)]
    [hashtable[]]$Members
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "Cần cài GitHub CLI (gh) và chạy 'gh auth login' trước khi chạy script này."
}

$FullRepo = "$Owner/$RepoName"

# 1. Tạo repo từ template nếu truyền TemplateRepo
if ($TemplateRepo -ne "") {
    Write-Host "==> Tạo repo public $FullRepo từ template $TemplateRepo..." -ForegroundColor Cyan
    gh repo create $FullRepo --template $TemplateRepo --public
    Start-Sleep -Seconds 3
}

# 2. Cấu hình chỉ cho Squash merge & tự xóa branch sau merge
Write-Host "==> Cấu hình Squash merge only & auto-delete head branches..." -ForegroundColor Cyan
gh repo edit $FullRepo `
    --enable-squash-merge `
    --enable-merge-commit=false `
    --enable-rebase-merge=false `
    --delete-branch-on-merge

# 3. Mời 4 thành viên với quyền Write (push)
foreach ($m in $Members) {
    $u = $m.Username
    Write-Host "==> Mời $u vào $FullRepo (quyền push/Write)..." -ForegroundColor Cyan
    gh api -X PUT "repos/$FullRepo/collaborators/$u" -f permission=push | Out-Null
}

# 4. Tạo sẵn 4 Issue Bài 1
foreach ($m in $Members) {
    $u = $m.Username
    $name = $m.DisplayName
    $title = "Bài 1: tạo file giới thiệu cho $name"
    $body = @"
## Mô tả công việc
Tạo file ``members/$u.md`` (theo đúng GitHub username ``$u``) để giới thiệu ngắn về bản thân (3 dòng: tên, vai trò dự kiến, sở thích/kỳ vọng).

## Tiêu chí hoàn thành
- [ ] Tạo branch từ ``main`` mới nhất theo quy ước ``docs/<số-issue>-gioi-thieu-<ten>``
- [ ] Tạo và commit file ``members/$u.md`` (không sửa file của bạn khác)
- [ ] Mở Pull Request có ``Closes #<số-issue>`` và chọn 1 đồng đội làm Reviewer
- [ ] Được ít nhất 1 Approve, Squash & Merge và xóa branch
"@
    Write-Host "==> Tạo Issue cho $name ($u)..." -ForegroundColor Cyan
    gh issue create --repo $FullRepo --title $title --body $body --assignee $u
}

# 5. Bật Branch protection cho main (yêu cầu PR + 1 approval)
# Lưu ý: GitHub Free cho tổ chức chỉ hỗ trợ branch protection trên repo public.
Write-Host "==> Bật Branch protection cho nhánh main..." -ForegroundColor Cyan
$protectionPayload = @{
    required_status_checks = $null
    enforce_admins = $false
    required_pull_request_reviews = @{
        dismiss_stale_reviews = $false
        require_code_owner_reviews = $false
        required_approving_review_count = 1
    }
    restrictions = $null
} | ConvertTo-Json -Depth 5

$protectionPayload | gh api -X PUT "repos/$FullRepo/branches/main/protection" --input - | Out-Null

Write-Host "`nHoàn tất thiết lập $FullRepo!" -ForegroundColor Green
