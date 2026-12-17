<#
.SYNOPSIS
    Tạo sẵn tình huống Merge Conflict cho Phần 6 (Trainer demo) trên repo demo của Trainer.
    Script sẽ:
      1. Clone repo demo vào thư mục tạm.
      2. Tạo branch practice/a sửa dòng 1 của practice/motto.txt -> push -> mở PR & merge vào main.
      3. Tạo branch practice/b sửa cùng dòng 1 của practice/motto.txt -> push -> mở PR (đang báo conflict).

.EXAMPLE
    .\setup-conflict-demo.ps1 -Repo "your-org/ws1-trainer-demo"
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$Repo
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "Cần cài GitHub CLI (gh) và chạy 'gh auth login' trước."
}
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Cần cài Git trước."
}

$TempDir = Join-Path $env:TEMP ("ws1-conflict-demo-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
Write-Host "==> Clone $Repo vào $TempDir..." -ForegroundColor Cyan
gh repo clone $Repo $TempDir

Push-Location $TempDir
try {
    git switch main
    git pull

    # Branch practice/a
    Write-Host "==> Tạo branch practice/a và merge vào main..." -ForegroundColor Cyan
    git switch -c practice/a
    Set-Content -Path "practice/motto.txt" -Value "Chậm mà chắc, luôn pull main trước khi tạo branch." -Encoding UTF8
    git add practice/motto.txt
    git commit -m "docs: cập nhật motto theo phương án A"
    git push -u origin practice/a

    gh pr create --repo $Repo --base main --head practice/a `
        --title "docs: cập nhật motto phương án A" `
        --body "Demo chuẩn bị cho Phần 6 (PR A đã merge)."
    gh pr merge practice/a --repo $Repo --squash --delete-branch

    # Quay về main (lưu ý chưa cần pull để tạo conflict rõ ràng từ commit gốc)
    git switch main
    git switch -c practice/b
    Set-Content -Path "practice/motto.txt" -Value "Làm nhanh nhưng không quên viết mô tả PR rõ ràng." -Encoding UTF8
    git add practice/motto.txt
    git commit -m "docs: cập nhật motto theo phương án B"
    git push -u origin practice/b

    Write-Host "==> Mở PR practice/b (sẽ báo conflict với main)..." -ForegroundColor Cyan
    gh pr create --repo $Repo --base main --head practice/b `
        --title "docs: cập nhật motto phương án B" `
        --body "Demo Phần 6: PR này đang conflict với main do cùng sửa dòng 1 của practice/motto.txt."

    Write-Host "`nXong! Mở tab Pull requests trên https://github.com/$Repo để kiểm tra PR practice/b đang báo conflict." -ForegroundColor Green
}
finally {
    Pop-Location
    Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
}
