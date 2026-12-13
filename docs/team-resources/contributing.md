# Đóng góp trong repo đội

## Quy định cuộc thi

- Không push trực tiếp lên `main`. Mọi thay đổi của đội đi qua Pull Request.
- Tính năng dùng branch `feature/<ten-tinh-nang>`, sửa lỗi dùng `fix/<ten-loi>`.
- PR chỉ được merge sau khi ít nhất một thành viên khác trong đội review và approve.
- Mỗi thành viên cần tối thiểu hai PR hợp lệ được merge vào `main`. BTC xác nhận cách tính PR tài liệu, test, onboarding và bài bù; chưa mặc định những PR này được tính.
- Bài bù nộp qua PR cho mentor theo hướng dẫn riêng của BTC.

## Quy ước áp dụng trong Starter Pack

Đây là cách triển khai đơn giản cho đội, không phải tiêu chí chấm điểm bổ sung.

- Tạo Issue có mục tiêu và tiêu chí nghiệm thu trước khi làm; một assignee chịu trách nhiệm chính.
- Branch viết thường, không dấu, nối từ bằng dấu gạch ngang. Thay đổi tài liệu hoặc công cụ dùng `feature/<mo-ta-cong-viec>` để giữ hai nhóm tên branch đơn giản.
- Commit rõ nội dung: `docs: bo sung huong dan clone`, `feat: them ...`, `fix: sua ...`, `test: kiem tra ...`, `chore: cap nhat ...`. Không cần cài công cụ kiểm tra commit.
- Một PR giải quyết một mục tiêu nhỏ, liên kết Issue, ghi cách kiểm tra. Mở Draft khi muốn xin góp ý sớm.
- Chọn reviewer là đồng đội khác; luân phiên để mọi người thực hành. Mentor hỗ trợ khi vướng, không thay thế approval của đồng đội.
- Đề xuất squash merge và xóa branch sau merge để lịch sử dễ đọc.

## Checklist trước merge

- [ ] Thay đổi đáp ứng tiêu chí nghiệm thu của Issue.
- [ ] Tác giả đọc và giải thích được thay đổi, kể cả code AI tạo.
- [ ] Có hướng dẫn kiểm tra và kết quả thực tế trong PR.
- [ ] Lệnh kiểm tra phù hợp đã đạt; nếu chưa có công cụ thì ghi rõ cách kiểm tra thủ công.
- [ ] Không chứa secret, dữ liệu cá nhân thật hoặc file sinh tự động.
- [ ] Tài liệu được cập nhật nếu cách sử dụng thay đổi.
- [ ] Một đồng đội khác đã approve; góp ý yêu cầu sửa đã được xử lý.
- [ ] Không có conflict và các kiểm tra bắt buộc trên GitHub đã đạt, nếu có.

## Review có trách nhiệm

Reviewer đọc diff, đối chiếu Issue và thử kiểm tra theo PR. Với UI, xem cả luồng lỗi, dữ liệu trống và khả năng sử dụng. Ghi nhận xét cụ thể: vị trí, vấn đề, ảnh hưởng và đề xuất. Không approve chỉ để đủ thủ tục. Sau thay đổi đáng kể, yêu cầu review lại.

Không chia vụn thay đổi vô nghĩa để đủ PR. Không đánh giá cá nhân chỉ bằng số commit hoặc số dòng code. Hướng dẫn thao tác chi tiết: [GitHub workflow](../github-workflow.md).
