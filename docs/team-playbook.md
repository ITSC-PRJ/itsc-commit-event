# Cách đội bốn người làm bản đầu tiên

Mục tiêu là có một luồng theo đề chạy được trên máy của cả đội. Thực hiện theo thứ tự: **chạy cùng một khung → làm một luồng đầu tiên → chia việc còn lại → ghép và kiểm tra thường xuyên**.

## 1. Cùng chạy được khung sản phẩm

Sau khi thống nhất Proposal và stack, chọn một người phụ trách khởi tạo khung và một người khác thử lại. Khung có điểm khởi chạy, công cụ cần cài, dữ liệu mẫu và cách chạy/kiểm tra ghi trong README. Người thử làm từ bản clone mới trên Windows và ghi lại chỗ thiếu. Cả đội xác nhận chạy được bản đã merge vào `main` trước khi phát triển tính năng song song.

Trước khi mở Issue tính năng đầu tiên, đội có thể điền bốn dòng sau vào một Issue chung:

| Đội thống nhất | Điền bằng thông tin của đề |
|---|---|
| Người dùng và vấn đề | Ai đang vướng việc gì? |
| Luồng làm trước | Người dùng bắt đầu ở đâu, làm gì và thấy kết quả gì? |
| Dữ liệu tối thiểu | Cần những trường nào, trường nào bắt buộc và có cần giữ qua lần mở lại hoặc dùng chung giữa các máy không? |
| Điều kiện để demo | Dữ liệu mẫu nào, thao tác nào, kết quả nào chứng minh luồng hoạt động? |

Nếu chưa chọn được API, database hoặc nền tảng deploy công khai, ghi câu hỏi vào Issue và hỏi mentor trước khi chọn công cụ cho phần đó.

## 2. Tổ chức thư mục theo một sơ đồ chung

Lấy cấu trúc mặc định của framework đội chọn. Trong PR khởi tạo, ghi vào README **file khởi chạy ở đâu, một tính năng mẫu nằm ở đâu và test của nó ở đâu** để cả đội và AI có cùng điểm tham chiếu.

Ví dụ minh họa nếu stack dùng `src/` và `tests/`. Tên và vị trí thực tế theo stack:

```text
repo-doi/
├── README.md            # Lệnh chạy và bản đồ mã
├── src/                # Điểm khởi chạy và các file sản phẩm
├── tests/              # Kiểm thử nếu stack đặt riêng
├── docs/               # Đề, hướng dẫn và tài liệu của đội
└── .github/            # Mẫu Issue, PR và CI
```

Đặt file giao diện và xử lý của một tính năng ở vị trí dễ tìm, theo quy ước chung của dự án. Nếu framework đã có thư mục trang, route hoặc test cạnh mã, dùng các vị trí đó. Chỉ tách thêm thư mục theo tính năng khi một nhóm file đã đủ lớn, hoặc tách mã dùng chung khi thật sự có nhiều nơi sử dụng. Một người cập nhật sơ đồ trong README nếu cả đội đổi cấu trúc.

## 3. Làm một luồng rồi mới chia song song

Chọn một việc người dùng có thể làm từ đầu đến cuối. Một người làm nhánh đầu, một người ghép cặp để đọc và thử, rồi cả đội chạy bản đã merge. Dùng cách tổ chức của luồng này làm mẫu cho việc tiếp theo. Mỗi Issue sau đó ghi **người làm, người review, việc chờ, phần dự kiến sửa và cách kiểm tra**.

Ví dụ cách chia việc cho một luồng giả định “gửi yêu cầu”. Đội thay bằng luồng từ đề thật.

| Người phụ trách | Việc và kết quả cần thấy | Cần thống nhất trước |
|---|---|---|
| Bạn 1 | Tạo đường đi từ biểu mẫu đến phản hồi trên màn hình với dữ liệu mẫu đã thống nhất. | Tên trường, trường bắt buộc và phản hồi khi thành công hoặc lỗi. |
| Bạn 2 | Sau khi luồng đầu chạy, cải thiện kiểm tra đầu vào. Người dùng thấy trường còn thiếu và biết cách sửa. | Giữ tên trường và giao diện trao đổi dữ liệu đã chốt. |
| Bạn 3 | Nếu đề cần lưu dữ liệu, nối chỗ đang dùng dữ liệu mẫu với cách lưu đã duyệt. | Dùng cùng đầu vào và kết quả đã thống nhất. Trao đổi với bạn 2 nếu cùng chạm một file. |
| Bạn 4 | Chuẩn bị dữ liệu giả và cách kiểm tra, rồi bổ sung một kiểm thử hoặc sửa một lỗi cụ thể tìm được. | Viết rõ cách tái hiện để người khác thử trên máy mình. |

Vai trò có thể đổi theo từng luồng. Ghép cặp bạn mới với người đã chạy được project. Bạn nhận Issue tự thao tác trên nhánh của mình và giải thích phần đóng góp. Mỗi người cần hai PR hợp lệ theo thể lệ. Dựa trên các việc thật còn lại để lên phần đóng góp tiếp theo cho cả bốn bạn.

Nếu hai Issue cùng sửa một file hoặc thay đổi dữ liệu mà phần kia đang dùng, thống nhất thứ tự merge. Người làm sau cập nhật từ `main` trước khi tiếp tục. Nếu chưa làm tiếp được, comment ngay vào Issue **đang vướng gì, cần ai và có thể làm việc nào trong lúc chờ**. Ở mỗi lần ghép việc, chạy lại luồng chính trên `main`. [Ghép nhánh và xử lý conflict](github-workflow.md)

## 4. Chứng minh phần đã làm

Tác giả chỉ gửi phần code mình giải thích được, kể cả phần AI viết. Người review thử lại bước quan trọng và hỏi tác giả: **Dữ liệu vào ở đâu? Đoạn nào xử lý? Khi sai thì người dùng thấy gì?** Nếu chưa tái hiện được kết quả, ghi rõ bước bị vướng vào PR để sửa.

Trước khi gọi bản đầu tiên là chạy được, nhờ một bạn chưa viết phần đó mở từ clone mới, chạy đúng README và demo luồng chính. Thử thêm một trường hợp sai hoặc trống nếu có. Nếu chưa làm được, sửa mã hoặc hướng dẫn rồi thử lại. [Cách ghi kết quả kiểm thử](testing-and-demo.md#khi-có-sản-phẩm)

### Khi dùng AI cho một Issue

Gửi mục tiêu, tiêu chí nghiệm thu và phần mã liên quan. Dùng dữ liệu giả, giữ thông tin xác thực ngoài prompt. Nếu đề xuất đụng vào phần việc của đồng đội hoặc cần thêm thư viện, thống nhất với đội trước khi sửa.

Trước khi gửi PR, đọc `git diff`, chạy lại luồng chính và thử trường hợp lỗi của Issue. Ghi thao tác và kết quả thực tế để người review thử lại.
