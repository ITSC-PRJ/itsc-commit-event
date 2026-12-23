# Workshop 2: Lý thuyết để soạn slide

## Slide 1. Mục tiêu
- Biết giao việc và kiểm tra kết quả của AI agent trong Antigravity
- Phối hợp nhóm qua GitHub: từ Issue đến merge
- Hiểu cách ghép code của nhiều người mà không làm hỏng sản phẩm

*Ghi chú giảng: Buổi 1 học từng khái niệm GitHub, buổi này dùng chúng trong một quy trình làm việc thật.*

## Slide 2. Antigravity là gì?
- Công cụ lập trình của Google, làm việc cùng AI agent
- **Agent** khác chatbot ở chỗ không chỉ trả lời mà còn thực hiện công việc
- Agent có thể đọc code, sửa file, chạy lệnh và thử trang web
- Con người giao việc, duyệt và chịu trách nhiệm
- Yêu cầu: từ 18 tuổi trở lên

*Ghi chú giảng: Hãy xem agent như một thành viên mới, làm nhanh nhưng cần được hướng dẫn rõ và kiểm tra.*

## Slide 3. Cách sử dụng
- Cài đặt, đăng nhập, mở thư mục dự án thành một Project
- `/plan`: agent lập kế hoạch để mình xem trước khi sửa
- Proceed: đồng ý cho thực hiện
- Review: xem từng dòng code đã thay đổi
- `/browser`: agent mở trình duyệt để chạy thử
- Đọc kỹ lệnh trước khi cấp quyền cho agent chạy

## Slide 4. Viết yêu cầu cho agent
Một yêu cầu tốt gồm:
- **Mục tiêu:** cần làm gì
- **Phạm vi:** được sửa file nào
- **Tiêu chí:** thế nào là xong

Ví dụ chưa tốt: "Làm cái giỏ hàng đi."

Ví dụ tốt: "Trong js/cart.js, cho phép thêm món và hiện tổng tiền. Không sửa file khác."

## Slide 5. Kết nối với GitHub
- **Git:** công cụ quản lý phiên bản trên máy
- **GitHub:** dịch vụ lưu repo trực tuyến và cộng tác
- **Clone:** tải repo về máy. **Pull:** lấy thay đổi mới. **Push:** đẩy commit lên
- `gh auth login`: đăng nhập GitHub từ dòng lệnh
- Không đưa mật khẩu hay token vào chat và code

*Ghi chú giảng: Antigravity làm việc trên bản clone ở máy, GitHub chỉ thấy thay đổi sau khi push.*

## Slide 6. Core Build
- **Chức năng cốt lõi:** thiếu nó thì sản phẩm không giải quyết được vấn đề
- **MVP:** phiên bản nhỏ nhất mà người dùng dùng được
- Làm chức năng cốt lõi trước, trang trí sau
- Mỗi chức năng: 1 Issue, 1 branch, 1 người phụ trách
- Commit nhỏ, mỗi commit một thay đổi rõ ràng

## Slide 7. Code Standardization
- **Đặt tên:** thống nhất, ví dụ `addToCart` (camelCase), `menu-item` (kebab-case)
- **Trình bày:** cùng kiểu thụt lề, mỗi hàm làm một việc
- **Tổ chức:** quy định file nào chứa gì
- **Commit:** `feat:` thêm chức năng, `fix:` sửa lỗi, `docs:` tài liệu
- `AGENTS.md`: file quy tắc để agent làm theo
- Lợi ích: dễ đọc, dễ review, giảm xung đột

*Ghi chú giảng: Code được đọc nhiều lần hơn được viết, nên hãy viết cho người khác đọc.*

## Slide 8. Feature Integration
- Ghép các chức năng thành sản phẩm hoàn chỉnh
- **Giao kèo:** thống nhất trước tên hàm, dữ liệu nhận vào và trả ra
- Có thể dùng dữ liệu giả để làm song song khi phần khác chưa xong
- Ghép sớm, ghép thường xuyên
- Sau khi ghép, thử lại toàn bộ luồng sử dụng

*Ghi chú giảng: Từng phần chạy đúng chưa chắc ghép lại đã đúng.*

## Slide 9. Lỗi thường gặp và cách xử lý
| Loại lỗi | Dấu hiệu |
| --- | --- |
| Cú pháp | Code không chạy, console báo SyntaxError |
| Khi chạy | Đang dùng thì lỗi, ví dụ hàm không tồn tại |
| Logic | Không báo lỗi nhưng kết quả sai |

Quy trình: tái hiện → đọc thông báo → tìm nguyên nhân → sửa → thử lại.

Khi nhờ AI: gửi thông báo lỗi và yêu cầu giải thích trước khi sửa.

## Slide 10. Git Conflict
- Thường xảy ra khi hai branch sửa cùng một dòng
- Cũng có thể xảy ra khi một bên xóa file mà bên kia sửa
- Git không tự chọn được nên cần con người quyết định

```
<<<<<<< HEAD
Code ở branch hiện tại
=======
Code ở branch được gộp vào
>>>>>>> ten-branch
```

- Cách xử lý: đọc cả hai, trao đổi với người viết, chọn hoặc kết hợp, xóa dấu conflict, thử, commit
- Phòng tránh: chia việc rõ, cập nhật main thường xuyên, PR nhỏ

## Slide 11. Pull Request và Review
- **PR:** đề nghị gộp branch của mình vào nhánh chung
- Mô tả PR: thay đổi gì, liên quan Issue nào, đã thử ra sao
- Review kiểm tra: đúng yêu cầu, chạy được, đúng quy tắc, không lộ thông tin mật
- **Comment:** góp ý. **Approve:** đồng ý. **Request changes:** cần sửa
- Góp ý vào code, không góp ý vào người

*Ghi chú giảng: Code do AI viết cũng phải review như code của người.*

## Slide 12. Merge
- Chỉ merge khi đã review và không còn conflict
- `Closes #số` trong PR giúp Issue tự đóng khi merge vào nhánh chính
- Sau merge: xóa branch cũ, cập nhật main, thử lại sản phẩm

## Slide 13. Tổng kết
**Issue → Branch → Code → Commit → Push → PR → Review → Merge**

- Quy tắc chung giúp nhóm làm nhanh hơn
- AI hỗ trợ, nhóm vẫn phải hiểu và kiểm tra code
