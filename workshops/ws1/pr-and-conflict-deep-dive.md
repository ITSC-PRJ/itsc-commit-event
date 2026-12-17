# Bài giảng chuyên sâu: Pull Request & Merge Conflict trong dự án thật

> **Mục tiêu:** Giúp học viên hiểu PR và Merge Conflict không chỉ là "mấy lệnh Git cho xong thủ tục", mà là cách cả đội phối hợp làm việc trên một sản phẩm web thật (ví dụ: **Web app Quản lý Sự kiện CLB ITSC** dùng Next.js + TypeScript).

---

## Bối cảnh dự án thật dùng xuyên suốt bài giảng

Giả sử đội 4 người đang làm app **ITSC Event Hub** (tuần 2 của cuộc thi):
- **An (Frontend):** phụ trách Issue `#12` — *Thêm nút & trang Tạo sự kiện*.
- **Bình (Frontend):** phụ trách Issue `#14` — *Thêm nút & trang Danh sách sự kiện*.
- **Chi (Backend/API):** phụ trách Issue `#15` — *Validate số lượng vé tối đa ở API*.
- **Dũng (QA / Reviewer):** phụ trách kiểm thử và review chéo PR của An.

---

## Phần 1: Pull Request (PR) trong dự án thật

### 1.1. So sánh: PR "ác mộng" vs PR chuẩn dự án thật

Trainer chiếu 2 ví dụ cạnh nhau để học viên tự chỉ ra lỗi ở PR "ác mộng":

| Tiêu chí | ❌ PR "ác mộng" (hay gặp ở newbie) | ✅ PR chuẩn dự án thật |
|---|---|---|
| **Tiêu đề** | `update code` / `fix bug` / `an` | `feat: thêm form tạo sự kiện` |
| **Liên kết Issue** | Không có | `Closes #12` |
| **Phạm vi thay đổi** | Sửa **18 file** (làm luôn trang Login, sửa lại CSS của Bình, dính cả `.env` và `node_modules`) | Chỉ **3 file** đúng phạm vi Issue `#12` (`CreateEventForm.tsx`, `page.tsx`, `event.ts`) |
| **Mô tả PR** | Trống trơn | Nêu rõ: đã làm gì, cách tự test (nhập dữ liệu mẫu → bấm Lưu → F5 vẫn còn), **ảnh chụp màn hình UI** |
| **Trạng thái code** | Còn sót `console.log("test123")`, chưa chạy thử khi nhập thiếu tên | Đã tự đọc diff, xóa `console.log`, chạy `npm run build` / kiểm tra UI trước khi nhờ review |

**Câu nói chốt của Trainer:**
> *"Khi mở PR, hãy tưởng tượng đồng đội của bạn đang phải đọc 200 dòng code vào lúc 11 giờ đêm. PR càng nhỏ, mô tả càng rõ, ảnh chụp càng đầy đủ thì bạn càng được Approve nhanh và ít bug về sau."*

---

### 1.2. Cách Reviewer đọc PR như một Dev thật (Quy trình 4 bước)

Dũng nhận được yêu cầu review PR `#18` của An (`feat/12-form-tao-su-kien`). Dũng không bấm **Approve** mù quáng mà làm theo 4 bước:

1. **Bước 1 — Đọc Issue `#12` trước (30 giây):**
   - Xem yêu cầu là gì: *"Cho phép CLB tạo sự kiện mới gồm: tên, ngày diễn ra, sức chứa (> 0)."*
2. **Bước 2 — Đọc mô tả PR & ảnh chụp (1 phút):**
   - Xem An đã test những case nào chưa? Có `Closes #12` chưa?
3. **Bước 3 — Đọc tab `Files changed` từ trên xuống (3–5 phút), soi 4 thứ:**
   - **Rác / Bảo mật:** Có file `.env`, API key, `console.log`, hay file của người khác bị sửa nhầm không?
   - **Logic & Edge case (ca khó):** Nếu người dùng bỏ trống tên, hoặc nhập `capacity = -10` thì code xử lý thế nào?
   - **Trải nghiệm người dùng:** Nút bấm có bị vô hiệu hóa khi đang gửi (tránh bấm đúp tạo 2 sự kiện) không?
   - **Khả năng đọc hiểu:** Tên biến `d`, `tmp1`, `abc` hay rõ ràng như `eventTitle`, `maxCapacity`?
4. **Bước 4 — Để lại comment cụ thể & chọn trạng thái Review:**
   - **Phân biệt Blocker (bắt buộc sửa) và Nit (gợi ý nhẹ):**
     - ❌ *Comment tệ:* `"Code chỗ này kỳ quá, sửa lại đi"` (tác giả không biết sửa gì).
     - ✅ *Blocker chuẩn:* `"Chỗ dòng 42 đang cho phép capacity <= 0 gửi thẳng lên API, sẽ gây lỗi 500. Nhờ An thêm check capacity > 0 trước khi submit nhé."` → Chọn **Request changes**.
     - ✅ *Nit chuẩn:* `"[Nit] Gợi ý đổi tên biến x thành eventDate cho dễ đọc hơn, không bắt buộc sửa ngay."`

---

### 1.3. Vòng lặp sửa code sau khi bị `Request changes`

Đây là chỗ newbie hay làm sai nhất (hay đóng PR mở PR mới hoặc tạo branch mới). Trainer nhấn mạnh:

1. An vẫn đứng ở **đúng branch cũ** (`feat/12-form-tao-su-kien`).
2. An sửa lỗi check `capacity > 0` trong VS Code, test lại trên trình duyệt.
3. Chạy 3 lệnh quen thuộc:
   ```bash
   git add src/components/CreateEventForm.tsx
   git commit -m "fix: kiểm tra capacity lớn hơn 0 trước khi submit"
   git push
   ```
4. **Điều kỳ diệu:** PR `#18` trên GitHub **tự động cập nhật** commit mới!
5. An trả lời comment của Dũng (*"Đã sửa ở commit mới và test với capacity = 0, đã chặn được"*), bấm **Resolve conversation**, và bấm biểu tượng **Re-request review** bên cạnh tên Dũng.
6. Dũng kiểm tra lại → bấm **Approve**.
7. An bấm **Squash and merge** → **Delete branch** → về máy chạy `git switch main && git pull`.

---

## Phần 2: Merge Conflict trong dự án thật

### 2.1. Tại sao trong dự án thật rất hay gặp Conflict?

**Bản chất:** Git rất thông minh — nếu An sửa `file-A.tsx` còn Bình sửa `file-B.tsx`, hoặc cùng sửa 1 file nhưng An sửa dòng 10 còn Bình sửa dòng 80, **Git tự ghép được 100%, không hề conflict**.

Conflict **chỉ xảy ra** khi hai nhánh cùng sửa **trên cùng một dòng (hoặc các dòng kề sát nhau)** từ cùng một gốc `main`.

---

### 2.2. Ví dụ thực tế 1 (Hay gặp nhất): Hai bạn cùng thêm nút vào trang chủ `src/app/page.tsx`

**Tình huống:**
- Lúc 9h sáng, `main` ở dòng 44 của `src/app/page.tsx` chỉ có 1 nút:
  ```tsx
  <div className="flex flex-wrap gap-3">
    <Button asChild>
      <Link href="/api/health">Kiểm tra API Health</Link>
    </Button>
  </div>
  ```
- **Bình** tách nhánh từ 9h sáng để làm nút **"Danh sách sự kiện"** → PR của Bình được duyệt và **merge vào `main` lúc 10h**.
- **An** cũng tách nhánh từ 9h sáng (khi chưa có code của Bình) để làm nút **"Tạo sự kiện mới"**. Lúc 11h, An mở PR → GitHub báo đỏ: **`This branch has conflicts that must be resolved`**.

**An xử lý trên máy:**
```bash
git switch main
git pull
git switch feat/12-form-tao-su-kien
git merge main
```

**Mở `src/app/page.tsx` trong VS Code, An thấy:**
```tsx
      <div className="flex flex-wrap gap-3">
<<<<<<< HEAD
        <Button asChild>
          <Link href="/events/new">Tạo sự kiện mới</Link>
        </Button>
=======
        <Button asChild variant="outline">
          <Link href="/events">Danh sách sự kiện</Link>
        </Button>
>>>>>>> main
      </div>
```

**Cái bẫy chết người của newbie:**
- Nếu An bấm **Accept Current Change** → Nút *"Danh sách sự kiện"* của Bình **biến mất khỏi dự án**! Bình sẽ rất bực vì code vừa merge sáng nay bị xóa sạch.
- Nếu An bấm **Accept Incoming Change** → Nút *"Tạo sự kiện mới"* của chính An biến mất!

**Cách giải quyết đúng trong dự án thật:**
- Trong trường hợp này, cả 2 nút đều cần tồn tại song song! An chọn **Accept Both Changes** (hoặc tự tay gộp lại cho đẹp) để được:
  ```tsx
        <div className="flex flex-wrap gap-3">
          <Button asChild>
            <Link href="/events/new">Tạo sự kiện mới</Link>
          </Button>
          <Button asChild variant="outline">
            <Link href="/events">Danh sách sự kiện</Link>
          </Button>
        </div>
  ```
- Kiểm tra kỹ không còn bất kỳ dòng `<<<<<<<`, `=======`, `>>>>>>>` nào.
- Mở trình duyệt chạy thử trang `/` xem cả 2 nút đều hiện đẹp và bấm được.
- Hoàn tất merge:
  ```bash
  git add src/app/page.tsx
  git commit
  git push
  ```

---

### 2.3. Ví dụ thực tế 2 (Dễ gây lỗi build ngầm): Hai người cùng sửa Type / Schema chung

**Tình huống:** File `src/types/event.ts` dùng chung cho cả Frontend và Backend:
```ts
export interface CreateEventInput {
  title: string;
  eventDate: string;
}
```
- **Chi (Backend)** vừa merge thêm `maxCapacity: number;` vào interface.
- **An (Frontend)** ở nhánh khác lại thêm `location: string;` vào đúng cuối interface đó.
- Khi An `git merge main`, conflict xuất hiện:
  ```ts
  export interface CreateEventInput {
    title: string;
  <<<<<<< HEAD
    eventDate: string;
    location: string;
  =======
    eventDate: string;
    maxCapacity: number;
  >>>>>>> main
  }
  ```
- **Bài học quan trọng:**
  - Nếu bấm **Accept Both** máy móc ở đây, `eventDate: string;` sẽ bị **lặp 2 lần** (gây lỗi TypeScript!).
  - Do đó sau khi gộp, An phải **đọc lại cả khối code**, giữ duy nhất 1 dòng `eventDate: string;` và giữ cả `location` lẫn `maxCapacity`:
    ```ts
    export interface CreateEventInput {
      title: string;
      eventDate: string;
      location: string;
      maxCapacity: number;
    }
    ```
  - **Luôn chạy kiểm tra build/test** (`npm run build` hoặc `npm test`) sau khi giải conflict trước khi `git push`!

---

### 2.4. Ví dụ thực tế 3: Conflict ở `api/events/route.ts` — Khi hai người sửa **cùng 1 logic** (trái ngược nhau)

**Tình huống:** Chi sửa giới hạn số vé tối đa là `100` người, còn Dũng (làm theo yêu cầu mới của ban tổ chức) sửa cùng dòng đó thành `200` người:
```ts
<<<<<<< HEAD
const MAX_CAPACITY = 200;
=======
const MAX_CAPACITY = 100;
>>>>>>> main
```
- Ở đây **không thể** Accept Both (vì khai báo 2 biến trùng tên sẽ lỗi ngay).
- Cũng **không được tự đoán** mà chọn đại!
- **Quy tắc vàng:** Nhắn ngay cho Chi trong nhóm chat: *"Chỗ `MAX_CAPACITY` đang conflict giữa 100 với 200, ban tổ chức chốt 200 rồi đúng không để mình giữ 200?"*. Thống nhất xong mới sửa, commit và push.

---

### 2.5. "Phao cứu sinh" khi giải conflict bị rối tung

Nếu bạn đang trong quá trình `git merge main`, lỡ tay sửa sai hết hoặc xóa nhầm code và muốn **quay lại trạng thái sạch sẽ ngay trước lúc gõ `git merge`**, chỉ cần chạy:

```bash
git merge --abort
```

> **Tuyệt đối không** dùng `git reset --hard` hay `git push --force` khi chưa hiểu rõ hoặc chưa có mentor đi kèm.

---

## Phần 3: 3 câu hỏi tình huống tương tác trên lớp

Trainer chiếu từng câu hỏi để cả lớp chọn đáp án trong chat (1, 2 hay 3):

1. **Tình huống 1:** Bạn vừa được Reviewer chọn **Request changes** trên PR `#18`. Bạn cần làm gì?
   - A. Đóng PR `#18`, tạo branch mới và mở PR `#19`.
   - B. Sửa tiếp trên **cùng branch cũ**, commit và push lên để PR `#18` tự cập nhật.
   - C. Tự bấm Squash and merge luôn cho kịp deadline.
   - *(Đáp án: **B**)*

2. **Tình huống 2:** Bạn merge `main` vào branch của mình và thấy conflict ở file menu điều hướng — bạn thêm mục *"Liên hệ"*, còn `main` mới thêm mục *"Giới thiệu"*. Bạn chọn thao tác nào?
   - A. Bấm `Accept Current` cho nhanh.
   - B. Giữ **cả hai** (Accept Both / tự gộp), xóa dấu conflict, rồi chạy thử giao diện xem có bị vỡ layout không.
   - C. Chạy `git push --force` đè lên `main`.
   - *(Đáp án: **B**)*

3. **Tình huống 3:** Bạn đang sửa conflict trong VS Code thì lỡ tay xóa mất nửa file và rối quá không nhớ bản cũ viết gì. Bạn chạy lệnh nào để quay lại trước lúc merge?
   - A. `git merge --abort`
   - B. `git commit -m "fix"`
   - C. Xóa thư mục dự án rồi clone lại.
   - *(Đáp án: **A**)*
