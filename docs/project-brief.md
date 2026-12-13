# ITSCommit · Đề bài và mốc nghiệm thu

Cuộc thi ITSCommit kéo dài **4 tuần**.

**Xây một web app giải quyết một vấn đề thật của CLB ITSC.** Chọn nhóm người dùng cụ thể, mô tả việc họ đang làm thủ công và kết quả họ cần. Ba đội chọn ba vấn đề khác nhau. Đội nộp trước giữ đề tài, đội trùng trao đổi với mentor để đổi hướng. Sau Proposal có thể điều chỉnh tính năng nhưng phải giữ vấn đề đã đăng ký.

## Tiến độ

Hạn nộp là **21:00 ngày cuối mỗi tuần**. Các ngày cụ thể do BTC thông báo.

| Mốc | Bằng chứng cần có |
|---|---|
| Tuần 1 · Proposal | [Một trang đề xuất](team-resources/proposal.md) để mentor phản hồi về tính hợp lệ và phạm vi |
| Tuần 2 · Checkpoint 1 | Issue và PR trong repo đội, mỗi bạn có ít nhất 1 PR đã merge, link deploy đầu tiên mở công khai |
| Tuần 3 · Checkpoint 2 | Chạy thử 3 tính năng MVP và Tech Challenge, mỗi bạn có ít nhất 2 PR đã merge |
| Tuần 4 · Nộp cuối | [Repo có link deploy, slide và video 2 phút](testing-and-demo.md) |
| Sau hạn nộp · Chung kết | Pitch 10 phút, demo trực tiếp và Q&A. Mỗi người trình bày cần đủ 2 PR hợp lệ |

Checkpoint dùng để theo dõi. Bỏ lỡ checkpoint ảnh hưởng điểm tiến độ, không bị loại theo thể lệ 4 tuần. Nộp cuối trễ bị trừ điểm. Giữ nguyên repo đã nộp đến khi có kết quả.

## Điều kiện nghiệm thu

1. Giới hạn MVP ở tối đa 3 tính năng. Lập kế hoạch đủ 3 để đáp ứng Proposal, Checkpoint 2 và mức điểm tối đa. Chạy trọn luồng trên laptop với dữ liệu mẫu. Dùng được trên điện thoại là điểm cộng.
2. Deploy công khai trên Vercel hoặc nền tảng miễn phí tương đương được mentor đồng ý. Người thử mở được mà không cần tài khoản GitHub hay Vercel.
3. Đọc và ghi qua API hoặc database. Thay đổi dữ liệu trên UI, tải lại và đối chiếu. Không hardcode dữ liệu chính.
4. Đăng ký đúng một hướng dưới đây và giải thích cách tích hợp vào luồng sản phẩm khi demo.
5. Theo [quy trình GitHub](github-workflow.md) cho mọi thay đổi. Gán Issue, tách nhánh, liên kết PR, nhờ đồng đội review, xử lý góp ý và conflict trước khi merge vào main. Push thẳng hoặc tự merge thiếu review không được tính.
6. Hoàn thiện [README đội](team-resources/team-readme.md). Mời ít nhất một thành viên hoặc ban của CLB dùng thử trước chung kết và đưa phản hồi vào slide.

## Chọn Tech Challenge

| Hướng | Cách chứng minh |
|---|---|
| AI Integration | Gửi đầu vào phù hợp tới API mô hình, hiển thị và dùng kết quả trong tính năng chính. Thử lỗi API. |
| Authentication & Authorization | Đăng ký, đăng nhập, tải lại vẫn giữ phiên, đăng xuất. Chứng minh một chức năng được bảo vệ hoặc dữ liệu tách theo người dùng. |
| Realtime & Notification | Chọn cập nhật phiên thứ hai không cần tải lại **hoặc** kích hoạt sự kiện và cho thấy thông báo được tạo và hiển thị. |
| External API Integration | Gọi API bên thứ ba, xử lý kết quả cho tính năng chính và trình diễn cách xử lý lỗi. |

Đội tự chọn stack, nên trao đổi với mentor ngay từ Proposal nếu dùng stack khác mẫu. Tự xây sản phẩm trong thời gian thi. Ghi nguồn thư viện, template và mã mở. Chỉ dùng dữ liệu giả, lưu bí mật trong biến môi trường phía server. Mỗi người phải giải thích được code của mình, kể cả phần dùng AI.

## Tự đánh giá

Khi tập demo, hãy tự đánh giá sáu phần gồm mức độ giải quyết vấn đề, quy trình GitHub, kỹ thuật và trải nghiệm người dùng, thuyết trình và trả lời câu hỏi, phối hợp và tiến độ, khả năng giải thích mã nguồn. Đối chiếu điểm từng phần với thể lệ chính thức do BTC công bố.
