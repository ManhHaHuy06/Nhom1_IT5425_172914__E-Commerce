<!-- Sinh tự động bởi parse_main_tex.py từ _audit_report/report_soict/main.tex (sha256 e2ae0dd409913722…, 1870 dòng). Không chỉnh tay. -->

# Bảng phân công đóng góp của nhóm [main.tex:L142]

[TABLE | line: main.tex:L145-L168 | type: table | label: N/A | caption: N/A]

| **Họ và tên** | **MSSV** | **Nhiệm vụ** | **Đánh giá** |
|---|---|---|---|
| Nguyễn Quốc Khánh | 20235118 | *[Điền nhiệm vụ]* | *[Điền đánh giá]* |
| Phạm Vương Minh Quang | 20235205 | *[Điền nhiệm vụ]* | *[Điền đánh giá]* |
| Ngô Đình Phong | 20235186 | *[Điền nhiệm vụ]* | *[Điền đánh giá]* |
| Lê Hoài Nam | 20235173 | *[Điền nhiệm vụ]* | *[Điền đánh giá]* |
| Lê Mạnh Hùng | 20235096 | *[Điền nhiệm vụ]* | *[Điền đánh giá]* |
| Mạnh Hà Huy | 202416224 | *[Điền nhiệm vụ]* | *[Điền đánh giá]* |
| Đàm Phú Đạt | 20235029 | *[Điền nhiệm vụ]* | *[Điền đánh giá]* |

# Tóm tắt [main.tex:L175]

Trong thương mại điện tử đa nhà bán hàng, dữ liệu đơn hàng biến đổi trạng thái liên tục xuyên suốt từ khâu đặt mua, thanh toán, vận chuyển đến đánh giá sau bán. Báo cáo trình bày quy trình thiết kế và triển khai nền tảng quản trị dữ liệu cùng hệ thống trực quan hóa nhằm phục vụ hai tác nhân là Ban giám đốc và nhà bán hàng trên bộ dữ liệu Olist tại Brazil gồm hơn 99 nghìn đơn hàng theo bốn giai đoạn nối tiếp. Ở bước khởi tạo nguồn, thay vì nạp tĩnh tệp phẳng, hệ thống tái lập các sự kiện lịch sử theo đồng hồ ảo vào cơ sở dữ liệu giao dịch chuẩn hóa nhằm mô phỏng chân thực quá trình vận hành. Ở bước thu thập và điều phối, luồng xử lý tự động trích xuất gia tăng dữ liệu giao dịch theo dấu mốc thời gian cập nhật, kết hợp chụp nhanh định kỳ các bảng danh mục về vùng tiếp nhận và đối soát độ đầy đủ phiên bản hàng giờ. Tại bước xử lý trung tâm, dữ liệu đi qua quy trình biến đổi và quản trị chất lượng theo kiến trúc kho hồ ba lớp: lớp dữ liệu thô lưu vết nguyên trạng lịch sử phiên bản; lớp dữ liệu tinh chế chuẩn hóa mô hình thực thể đồng thời cách ly các bản ghi vi phạm chất lượng; và lớp tổng hợp mô hình hóa đa chiều thành 8 bảng thị trường cùng 27 bảng gian hàng. Sau khi đối soát chéo độ chính xác giữa các tầng, dữ liệu được cập nhật nguyên tử sang tầng phục vụ phân tích độ trễ thấp. Cuối cùng, bước khai thác trực quan hóa hỗ trợ Ban giám đốc hoạch định chiến lược và những nhà bán hàng quản lý hoạt động kinh doanh.

# Danh mục từ viết tắt [main.tex:L190]

[TABLE | line: main.tex:L194-L235 | type: longtable | label: N/A | caption: N/A]

| **Ký hiệu** | **Thuật ngữ tiếng Anh** | **Giải nghĩa tiếng Việt** |
|---|---|---|
| 3NF | Third Normal Form | Dạng chuẩn thứ ba trong mô hình dữ liệu quan hệ |
| ACID | Atomicity, Consistency, Isolation, Durability | Bốn thuộc tính đảm bảo độ tin cậy của giao dịch |
| AOV | Average Order Value | Giá trị đơn hàng trung bình |
| BI | Business Intelligence | Hệ thống thông minh kinh doanh |
| BRL | Brazilian Real | Đồng Real Brazil (đơn vị tiền tệ giao dịch) |
| CDC | Change Data Capture | Thu thập dữ liệu thay đổi từ hệ thống nguồn |
| DAG | Directed Acyclic Graph | Đồ thị công việc có hướng không chu trình |
| DAX | Data Analysis Expressions | Ngôn ngữ biểu thức phân tích dữ liệu đa chiều |
| DDL | Data Definition Language | Ngôn ngữ định nghĩa lược đồ dữ liệu |
| DQ | Data Quality | Chất lượng dữ liệu |
| EDA | Exploratory Data Analysis | Phân tích dữ liệu khám phá |
| ELT / ETL | Extract – Load – Transform / Extract – Transform – Load | Quy trình Trích xuất – Nạp – Biến đổi / Trích xuất – Biến đổi – Nạp |
| GMV | Gross Merchandise Value | Tổng giá trị giao dịch hàng hóa qua sàn |
| IBGE | Instituto Brasileiro de Geografia e Estatística | Viện Địa lý và Thống kê Quốc gia Brazil |
| KPI | Key Performance Indicator | Chỉ số đo lường hiệu suất cốt lõi |
| LQ | Location Quotient | Hệ số định vị mức độ tập trung theo vùng |
| OLAP | Online Analytical Processing | Xử lý phân tích trực tuyến |
| OLTP | Online Transaction Processing | Xử lý giao dịch trực tuyến |
| PBIP | Power BI Project | Định dạng dự án mã nguồn mở phục vụ quản lý phiên bản Power BI |
| PBIR | Power BI Enhanced Report Format | Định dạng văn bản cấu trúc lưu bố cục trang và biểu đồ Power BI |
| PII | Personally Identifiable Information | Thông tin định danh cá nhân nhạy cảm |
| QoQ | Quarter-over-Quarter | Tốc độ tăng trưởng so với quý liền kề trước |
| RBAC | Role-Based Access Control | Kiểm soát truy cập dựa trên vai trò |
| RFM | Recency – Frequency – Monetary | Mô hình phân khúc Độ mới – Tần suất – Chi tiêu |
| RLS | Row-Level Security | Kiểm soát truy cập dữ liệu ở cấp độ từng dòng |
| SCD | Slowly Changing Dimension | Chiều dữ liệu biến đổi chậm |
| SKU | Stock Keeping Unit | Đơn vị định danh phân loại hàng hóa lưu kho |
| SLA | Service Level Agreement | Thỏa thuận cam kết chất lượng dịch vụ giao nhận |
| TMDL | Tabular Model Definition Language | Ngôn ngữ định nghĩa mô hình ngữ nghĩa dạng bảng của Power BI |
| YoY | Year-over-Year | Tốc độ tăng trưởng so với cùng kỳ năm trước |
