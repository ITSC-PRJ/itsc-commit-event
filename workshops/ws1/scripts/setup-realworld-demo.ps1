<#
.SYNOPSIS
    Dựng các ví dụ code thực tế (Next.js/TypeScript giả lập ITSC Event Hub), Issues thật,
    PR chuẩn đã merge, PR có inline review comment, PR conflict thực tế (UI + TypeScript + logic),
    và PR "ác mộng" để Trainer trình chiếu trực tiếp trên GitHub & VS Code.

.EXAMPLE
    .\setup-realworld-demo.ps1 -Repo "zoeisflying/ws1-trainer-demo"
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

$TempDir = Join-Path $env:TEMP ("ws1-realworld-demo-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
Write-Host "==> Clone $Repo vào $TempDir..." -ForegroundColor Cyan
gh repo clone $Repo $TempDir

Push-Location $TempDir
try {
    git switch main
    git pull

    # ==========================================================
    # 1. Đẩy khung code gốc (base commit) của dự án ITSC Event Hub
    # ==========================================================
    Write-Host "==> Tạo khung code gốc demo-app trên main..." -ForegroundColor Cyan
    New-Item -ItemType Directory -Force -Path "demo-app/src/app/api/events" | Out-Null
    New-Item -ItemType Directory -Force -Path "demo-app/src/components" | Out-Null
    New-Item -ItemType Directory -Force -Path "demo-app/src/types" | Out-Null

    Set-Content -Path "demo-app/README.md" -Encoding UTF8 -Value @"
# ITSC Event Hub (Ví dụ dự án thật cho Trainer)

Thư mục này chứa các ví dụ thực tế cho bài giảng **Pull Request & Merge Conflict**:
- `src/app/page.tsx`: Trang chủ (Conflict #1 - hai bạn cùng thêm nút điều hướng)
- `src/types/event.ts`: Kiểu dữ liệu dùng chung (Conflict #2 - bẫy trùng dòng khi bấm Accept Both)
- `src/app/api/events/route.ts`: API validate sức chứa (Conflict #3 - sửa trái ngược hằng số)
- `src/components/CreateEventForm.tsx`: Ví dụ review code (Blocker & Nit comment)
"@

    Set-Content -Path "demo-app/src/app/page.tsx" -Encoding UTF8 -Value @"
import Link from "next/link";
import { Button } from "@/components/ui/button";

export default function HomePage() {
  return (
    <main className="mx-auto flex min-h-screen max-w-3xl flex-col justify-center gap-6 px-6 py-12">
      <div className="space-y-2">
        <p className="text-sm font-medium text-muted-foreground">
          ITSC Event Hub · Mini-Project
        </p>
        <h1 className="text-3xl font-bold tracking-tight">
          Quản lý sự kiện CLB ITSC
        </h1>
      </div>

      <div className="flex flex-wrap gap-3">
        <Button asChild>
          <Link href="/api/health">Kiểm tra API Health</Link>
        </Button>
      </div>
    </main>
  );
}
"@

    Set-Content -Path "demo-app/src/types/event.ts" -Encoding UTF8 -Value @"
export interface CreateEventInput {
  title: string;
  eventDate: string;
}
"@

    Set-Content -Path "demo-app/src/app/api/events/route.ts" -Encoding UTF8 -Value @"
import type { CreateEventInput } from "@/types/event";

const MAX_CAPACITY = 50;

export function validateEventInput(input: CreateEventInput): string | null {
  if (!input.title.trim()) {
    return "Tên sự kiện không được để trống";
  }
  return null;
}

export { MAX_CAPACITY };
"@

    git add demo-app
    git commit -m "chore: khởi tạo khung code ví dụ ITSC Event Hub"
    git push origin main

    $BaseSha = (git rev-parse HEAD).Trim()

    function New-FeatureIssue {
        param([string]$Title, [string]$Problem, [string]$Scope, [string]$Acceptance, [string]$Verification)
        $tmpFile = Join-Path $env:TEMP ("issue-" + [guid]::NewGuid().ToString("N").Substring(0, 6) + ".md")
        @"
### Vấn đề và người sử dụng

$Problem

### Phạm vi thực hiện

$Scope

### Tiêu chí nghiệm thu

$Acceptance

### Cách kiểm tra dự kiến

$Verification
"@ | Set-Content -Path $tmpFile -Encoding UTF8
        try {
            $url = gh issue create --repo $Repo --title "[Feature] $Title" --body-file $tmpFile
            return ($url -split "/")[-1]
        }
        finally {
            Remove-Item $tmpFile -Force -ErrorAction SilentlyContinue
        }
    }

    function New-StandardPr {
        param([string]$Head, [string]$Title, [string]$IssueNum, [string]$Changes, [string]$Checks, [string]$Checklist)
        $tmpFile = Join-Path $env:TEMP ("pr-" + [guid]::NewGuid().ToString("N").Substring(0, 6) + ".md")
        @"
## Issue liên quan

Closes #$IssueNum

## Thay đổi và lý do

$Changes

## Cách kiểm tra và kết quả

$Checks

## Checklist

$Checklist
"@ | Set-Content -Path $tmpFile -Encoding UTF8
        try {
            return (gh pr create --repo $Repo --base main --head $Head --title $Title --body-file $tmpFile)
        }
        finally {
            Remove-Item $tmpFile -Force -ErrorAction SilentlyContinue
        }
    }

    # ==========================================================
    # 2. Tạo các Issue thật trên GitHub theo đúng mẫu feature.yml
    # ==========================================================
    Write-Host "==> Tạo các Issue ví dụ theo feature.yml..." -ForegroundColor Cyan
    $issue1Num = New-FeatureIssue `
        -Title "Thêm nút và trang danh sách sự kiện" `
        -Problem "Thành viên CLB ITSC chưa có chỗ xem danh sách các sự kiện sắp diễn ra trực tiếp trên web app, hiện phải lướt tìm tin nhắn cũ trong nhóm chat." `
        -Scope "- Tạo trang ``demo-app/src/app/events/page.tsx`` hiển thị danh sách sự kiện CLB.`n- Thêm nút điều hướng **Danh sách sự kiện** trên trang chủ ``demo-app/src/app/page.tsx``.`n- Không sửa luồng tạo sự kiện hay API ``/api/events``." `
        -Acceptance "- [ ] Trang chủ ``/`` hiển thị nút **Danh sách sự kiện** và bấm vào chuyển sang ``/events`` đúng nội dung.`n- [ ] Giao diện hiển thị rõ ràng ở màn hình mobile (~375px), không bị cuộn ngang.`n- [ ] Khi chưa có sự kiện nào, hiển thị trạng thái trống (empty state) rõ ràng, không crash." `
        -Verification "- Chạy ``npm run dev``, mở ``/`` trên trình duyệt, kiểm tra desktop và mobile (~375px).`n- Chạy ``npm run typecheck``, ``npm run lint``, ``npm test``, ``npm run build``."

    $issue2Num = New-FeatureIssue `
        -Title "Thêm form tạo sự kiện mới" `
        -Problem "Ban tổ chức sự kiện CLB ITSC đang phải tạo Google Forms rời rạc cho từng buổi workshop; cần một form ngay trên web app để tạo sự kiện mới nhanh và thống nhất dữ liệu." `
        -Scope "- Tạo Client Component ``demo-app/src/components/CreateEventForm.tsx``.`n- Thêm nút điều hướng **Tạo sự kiện mới** trên trang chủ ``demo-app/src/app/page.tsx``.`n- Gửi dữ liệu lên ``POST /api/events`` (phối hợp ``CreateEventInput`` ở ``demo-app/src/types/event.ts``)." `
        -Acceptance "- [ ] Người dùng nhập đủ ngày và sức chứa hợp lệ (``> 0``) thì gửi thành công (Happy path).`n- [ ] Khi bỏ trống ngày hoặc nhập ``capacity <= 0`` (ví dụ ``-5``), không gửi lên API mà hiện thông báo lỗi rõ ràng, không crash.`n- [ ] Form hiển thị gọn trên màn hình mobile (~375px), không cuộn ngang." `
        -Verification "- Mở ``npm run dev``, thử 3 trạng thái: nhập đúng, nhập ``capacity = -5``/bỏ trống, thu nhỏ ~375px.`n- Chạy ``npm run typecheck``, ``npm run lint``, ``npm test``, ``npm run build``."

    $issue3Num = New-FeatureIssue `
        -Title "Thêm trường maxCapacity và validate tối đa 100 vé" `
        -Problem "API ``/api/events`` hiện mới kiểm tra tên sự kiện bị trống, chưa giới hạn sức chứa tối đa (``maxCapacity``) theo quy mô phòng CLB (100 chỗ)." `
        -Scope "- Bổ sung ``maxCapacity: number`` vào ``CreateEventInput`` trong ``demo-app/src/types/event.ts``.`n- Cập nhật ``MAX_CAPACITY = 100`` và logic ``validateEventInput`` trong ``demo-app/src/app/api/events/route.ts``." `
        -Acceptance "- [ ] ``validateEventInput`` trả về ``null`` khi ``maxCapacity`` nằm trong khoảng ``1..100``.`n- [ ] Trả về thông báo lỗi rõ ràng khi ``maxCapacity <= 0`` hoặc ``> 100``.`n- [ ] Toàn bộ dự án pass ``typecheck`` với kiểu ``CreateEventInput`` mới." `
        -Verification "- Thử ``validateEventInput`` với giá trị biên ``0``, ``1``, ``100``, ``101``.`n- Chạy ``npm run typecheck``, ``npm run lint``, ``npm test``, ``npm run build``."

    $issue4Num = New-FeatureIssue `
        -Title "Thêm trường location và nâng giới hạn 200 vé" `
        -Problem "Các buổi workshop cần ghi rõ địa điểm tổ chức (phòng học hoặc link Google Meet) và nâng sức chứa tối đa từ 100 lên 200 cho sự kiện toàn khoa." `
        -Scope "- Thêm trường ``location: string`` vào ``CreateEventInput`` trong ``demo-app/src/types/event.ts``.`n- Cập nhật ``MAX_CAPACITY = 200`` trong ``demo-app/src/app/api/events/route.ts``." `
        -Acceptance "- [ ] ``CreateEventInput`` có trường ``location: string`` và giữ nguyên các trường đã thống nhất của đội.`n- [ ] ``MAX_CAPACITY`` cập nhật đúng mức ``200`` sau khi thống nhất với Backend.`n- [ ] Không gây lỗi trùng lặp hay gãy TypeScript build." `
        -Verification "- Kiểm tra lại ``event.ts`` và ``route.ts``, chạy ``npm run typecheck`` và ``npm run build``."

    $checklistAllDone = @"
- [x] Đáp ứng tiêu chí nghiệm thu của Issue.
- [x] Tôi đã đọc diff và hiểu thay đổi, kể cả phần AI hỗ trợ.
- [x] Đã kiểm tra phù hợp và ghi kết quả ở trên.
- [x] Đã cập nhật tài liệu nếu cần.
- [x] Không chứa secret hoặc dữ liệu cá nhân không cần thiết.
- [x] Đã yêu cầu một đồng đội khác review.
"@

    $checklistPartial = @"
- [ ] Đáp ứng tiêu chí nghiệm thu của Issue.
- [x] Tôi đã đọc diff và hiểu thay đổi, kể cả phần AI hỗ trợ.
- [ ] Đã kiểm tra phù hợp và ghi kết quả ở trên.
- [ ] Đã cập nhật tài liệu nếu cần.
- [x] Không chứa secret hoặc dữ liệu cá nhân không cần thiết.
- [x] Đã yêu cầu một đồng đội khác review.
"@

    # ==========================================================
    # 3. PR #A (Merged): Bình làm Issue 1 -> tạo nền cho Conflict #1
    # ==========================================================
    Write-Host "==> Tạo và merge PR của Bình (Issue #$issue1Num)..." -ForegroundColor Cyan
    $branchA = "feat/$issue1Num-danh-sach-su-kien"
    git switch -c $branchA $BaseSha

    New-Item -ItemType Directory -Force -Path "demo-app/src/app/events" | Out-Null
    Set-Content -Path "demo-app/src/app/events/page.tsx" -Encoding UTF8 -Value @"
export default function EventsPage() {
  return (
    <main className="mx-auto max-w-3xl px-6 py-12">
      <h1 className="text-2xl font-bold">Danh sách sự kiện CLB</h1>
      <p className="mt-2 text-muted-foreground">Workshop Git &amp; GitHub Workflow</p>
    </main>
  );
}
"@

    Set-Content -Path "demo-app/src/app/page.tsx" -Encoding UTF8 -Value @"
import Link from "next/link";
import { Button } from "@/components/ui/button";

export default function HomePage() {
  return (
    <main className="mx-auto flex min-h-screen max-w-3xl flex-col justify-center gap-6 px-6 py-12">
      <div className="space-y-2">
        <p className="text-sm font-medium text-muted-foreground">
          ITSC Event Hub · Mini-Project
        </p>
        <h1 className="text-3xl font-bold tracking-tight">
          Quản lý sự kiện CLB ITSC
        </h1>
      </div>

      <div className="flex flex-wrap gap-3">
        <Button asChild>
          <Link href="/api/health">Kiểm tra API Health</Link>
        </Button>
        <Button asChild variant="outline">
          <Link href="/events">Danh sách sự kiện</Link>
        </Button>
      </div>
    </main>
  );
}
"@

    git add demo-app/src/app/events/page.tsx demo-app/src/app/page.tsx
    git commit -m "feat: thêm trang và nút danh sách sự kiện"
    git push -u origin $branchA

    $prAUrl = New-StandardPr `
        -Head $branchA `
        -Title "feat: thêm trang và nút danh sách sự kiện" `
        -IssueNum $issue1Num `
        -Changes "- Tạo trang ``demo-app/src/app/events/page.tsx`` hiển thị danh sách sự kiện mẫu của CLB.`n- Thêm nút **Danh sách sự kiện** vào ``demo-app/src/app/page.tsx``." `
        -Checks "- Đã chạy ``npm run typecheck``, ``npm run lint``, ``npm test``, ``npm run build`` — đều đạt.`n- Kiểm tra trình duyệt: Happy path chuyển ``/events`` đúng, mobile (~375px) không cuộn ngang." `
        -Checklist $checklistAllDone
    gh pr comment $prAUrl --repo $Repo --body "Đã test bấm nút trên trình duyệt, giao diện gọn và đúng phạm vi Issue #$issue1Num. LGTM!"
    gh pr merge $prAUrl --repo $Repo --squash --delete-branch

    # ==========================================================
    # 4. PR #B (OPEN + Conflict #1 + Inline Review Comment): An làm Issue 2
    # ==========================================================
    Write-Host "==> Tạo PR của An (Issue #$issue2Num - conflict page.tsx + review comment)..." -ForegroundColor Cyan
    $branchB = "feat/$issue2Num-form-tao-su-kien"
    git switch -c $branchB $BaseSha

    Set-Content -Path "demo-app/src/app/page.tsx" -Encoding UTF8 -Value @"
import Link from "next/link";
import { Button } from "@/components/ui/button";

export default function HomePage() {
  return (
    <main className="mx-auto flex min-h-screen max-w-3xl flex-col justify-center gap-6 px-6 py-12">
      <div className="space-y-2">
        <p className="text-sm font-medium text-muted-foreground">
          ITSC Event Hub · Mini-Project
        </p>
        <h1 className="text-3xl font-bold tracking-tight">
          Quản lý sự kiện CLB ITSC
        </h1>
      </div>

      <div className="flex flex-wrap gap-3">
        <Button asChild>
          <Link href="/api/health">Kiểm tra API Health</Link>
        </Button>
        <Button asChild>
          <Link href="/events/new">Tạo sự kiện mới</Link>
        </Button>
      </div>
    </main>
  );
}
"@

    Set-Content -Path "demo-app/src/components/CreateEventForm.tsx" -Encoding UTF8 -Value @"
"use client";

import { useState } from "react";

export function CreateEventForm() {
  const [d, setD] = useState("");
  const [capacity, setCapacity] = useState(30);

  async function handleSubmit() {
    // Thiếu kiểm tra capacity <= 0 -> gửi lên API sẽ lỗi
    await fetch("/api/events", {
      method: "POST",
      body: JSON.stringify({ eventDate: d, capacity }),
    });
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-4">
      <input type="date" value={d} onChange={(e) => setD(e.target.value)} />
      <input type="number" value={capacity} onChange={(e) => setCapacity(Number(e.target.value))} />
      <button type="submit">Tạo sự kiện</button>
    </form>
  );
}
"@

    git add demo-app/src/app/page.tsx demo-app/src/components/CreateEventForm.tsx
    git commit -m "feat: thêm form tạo sự kiện mới"
    git push -u origin $branchB

    $prBUrl = New-StandardPr `
        -Head $branchB `
        -Title "feat: thêm form tạo sự kiện mới" `
        -IssueNum $issue2Num `
        -Changes "- Tạo Client Component ``demo-app/src/components/CreateEventForm.tsx``.`n- Thêm nút **Tạo sự kiện mới** vào trang chủ ``demo-app/src/app/page.tsx``." `
        -Checks "- Đã thử mở form trên ``npm run dev`` với dữ liệu hợp lệ (Happy path).`n- Chưa test kỹ trường hợp nhập ``capacity <= 0`` hoặc bỏ trống ngày (nhờ reviewer kiểm tra giúp)." `
        -Checklist $checklistPartial
    $prBNum = ($prBUrl -split "/")[-1]
    $prBHeadSha = (git rev-parse HEAD).Trim()

    # Thêm inline review comments mẫu (Blocker, Nit & 3 câu hỏi vibe-code-review) trên Files changed của PR #B
    $reviewPayload = @{
        commit_id = $prBHeadSha
        body = @"
Đã đối chiếu Issue #$issue2Num và đọc ``git diff`` theo quy trình ``vibe-code-review``:

- **Không lộ secret / đúng ranh giới Client:** ổn (``CreateEventForm.tsx`` không import server client hay key bí mật).
- **Lỗi cần sửa (Blocker):** Chưa đạt tiêu chí nghiệm thu cho trường hợp dữ liệu sai/thiếu (xem inline comment ở dòng 10).
- **Conflict với ``main``:** Nhánh đang conflict ở ``demo-app/src/app/page.tsx`` do PR vừa merge, nhờ bạn ``git merge main`` giữ cả 2 nút trước khi push lại.

**3 câu hỏi xác nhận hiểu code (nhờ tác giả trả lời trước khi mình Approve):**
1. Dữ liệu ngày và số lượng vé đi vào từ đâu?
2. Đoạn nào xử lý gửi và kiểm tra hợp lệ trước khi gọi ``/api/events``?
3. Khi người dùng nhập ``capacity = -5`` hoặc bỏ trống ngày thì màn hình hiện gì?
"@
        event = "COMMENT"
        comments = @(
            @{
                path = "demo-app/src/components/CreateEventForm.tsx"
                line = 10
                side = "RIGHT"
                body = "**[Blocker]** Chỗ này đang cho phép ``capacity <= 0`` (ví dụ người dùng nhập ``-5``) gửi thẳng lên API. Nhờ bạn thêm check ``if (capacity <= 0) return;`` và hiện thông báo lỗi nhé."
            },
            @{
                path = "demo-app/src/components/CreateEventForm.tsx"
                line = 6
                side = "RIGHT"
                body = "**[Nit]** Gợi ý đổi tên state ``d`` thành ``eventDate`` để đồng đội đọc code hiểu ngay."
            }
        )
    } | ConvertTo-Json -Depth 6

    $reviewPayload | gh api -X POST "repos/$Repo/pulls/$prBNum/reviews" --input - | Out-Null

    # ==========================================================
    # 5. PR #C (Merged): Chi làm Issue 3 -> tạo nền cho Conflict #2 & #3
    # ==========================================================
    Write-Host "==> Tạo và merge PR của Chi (Issue #$issue3Num)..." -ForegroundColor Cyan
    $branchC = "feat/$issue3Num-them-max-capacity"
    git switch main
    git pull
    git switch -c $branchC

    Set-Content -Path "demo-app/src/types/event.ts" -Encoding UTF8 -Value @"
export interface CreateEventInput {
  title: string;
  eventDate: string;
  maxCapacity: number;
}
"@

    Set-Content -Path "demo-app/src/app/api/events/route.ts" -Encoding UTF8 -Value @"
import type { CreateEventInput } from "@/types/event";

const MAX_CAPACITY = 100;

export function validateEventInput(input: CreateEventInput): string | null {
  if (!input.title.trim()) {
    return "Tên sự kiện không được để trống";
  }
  if (input.maxCapacity <= 0 || input.maxCapacity > MAX_CAPACITY) {
    return "Sức chứa phải nằm trong khoảng 1 đến 100";
  }
  return null;
}

export { MAX_CAPACITY };
"@

    git add demo-app/src/types/event.ts demo-app/src/app/api/events/route.ts
    git commit -m "feat: thêm trường maxCapacity và validate tối đa 100 vé"
    git push -u origin $branchC

    $prCUrl = New-StandardPr `
        -Head $branchC `
        -Title "feat: thêm trường maxCapacity và validate tối đa 100 vé" `
        -IssueNum $issue3Num `
        -Changes "- Bổ sung ``maxCapacity: number`` vào ``CreateEventInput`` trong ``demo-app/src/types/event.ts``.`n- Nâng ``MAX_CAPACITY = 100`` và kiểm tra biên ``1..100`` trong ``validateEventInput``." `
        -Checks "- Chạy ``npm run typecheck``, ``npm run lint``, ``npm test``, ``npm run build`` — đạt.`n- Thử ``validateEventInput`` với giá trị biên ``0``, ``1``, ``100``, ``101``." `
        -Checklist $checklistAllDone
    gh pr merge $prCUrl --repo $Repo --squash --delete-branch

    # ==========================================================
    # 6. PR #D (OPEN + Conflict #2 & #3): TypeScript Interface + MAX_CAPACITY
    # ==========================================================
    Write-Host "==> Tạo PR Conflict #2 & #3 (Issue #$issue4Num)..." -ForegroundColor Cyan
    $branchD = "feat/$issue4Num-them-location-va-gioi-han"
    git switch -c $branchD $BaseSha

    Set-Content -Path "demo-app/src/types/event.ts" -Encoding UTF8 -Value @"
export interface CreateEventInput {
  title: string;
  eventDate: string;
  location: string;
}
"@

    Set-Content -Path "demo-app/src/app/api/events/route.ts" -Encoding UTF8 -Value @"
import type { CreateEventInput } from "@/types/event";

const MAX_CAPACITY = 200;

export function validateEventInput(input: CreateEventInput): string | null {
  if (!input.title.trim()) {
    return "Tên sự kiện không được để trống";
  }
  return null;
}

export { MAX_CAPACITY };
"@

    git add demo-app/src/types/event.ts demo-app/src/app/api/events/route.ts
    git commit -m "feat: thêm trường location và nâng MAX_CAPACITY lên 200"
    git push -u origin $branchD

    New-StandardPr `
        -Head $branchD `
        -Title "feat: thêm trường location và nâng MAX_CAPACITY lên 200" `
        -IssueNum $issue4Num `
        -Changes "- Bổ sung ``location: string`` vào ``CreateEventInput`` trong ``demo-app/src/types/event.ts``.`n- Cập nhật ``MAX_CAPACITY = 200`` trong ``demo-app/src/app/api/events/route.ts``." `
        -Checks "- *(Ví dụ minh họa PR tách từ ``main`` cũ nên đang báo conflict ở ``event.ts`` và ``route.ts`` cần merge ``main`` trước khi chạy lại ``typecheck`` & ``build``).*" `
        -Checklist $checklistPartial | Out-Null

    # ==========================================================
    # 7. PR #E (OPEN - Ví dụ PR "ác mộng" để học viên soi lỗi)
    # ==========================================================
    Write-Host "==> Tạo PR ví dụ xấu ('update code')..." -ForegroundColor Cyan
    git switch main
    git pull
    $branchBad = "update-code"
    git switch -c $branchBad

    New-Item -ItemType Directory -Force -Path "demo-app/src/components" | Out-Null
    Set-Content -Path "demo-app/src/components/BadDebugExample.tsx" -Encoding UTF8 -Value @"
// File ví dụ PR xấu: còn sót console.log, tên biến tối nghĩa, không gắn Issue
export function Test({ a, b }: { a: any; b: any }) {
  console.log("debug123", a, b);
  return <div>{a}</div>;
}
"@
    git add demo-app/src/components/BadDebugExample.tsx
    git commit -m "update"
    git push -u origin $branchBad

    gh pr create --repo $Repo --base main --head $branchBad `
        --title "update code" `
        --body "done"

    Write-Host "`nHoàn tất! Đã dựng đủ ví dụ thật trên https://github.com/$Repo" -ForegroundColor Green
}
finally {
    Pop-Location
    Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
}
