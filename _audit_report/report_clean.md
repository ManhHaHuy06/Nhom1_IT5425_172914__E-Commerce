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

# Chương 1. Tổng quan bài toán và Phân tích nghiệp vụ [main.tex:L244]

## 1.1 Bối cảnh và mục tiêu [main.tex:L246]

### 1.1.1 Bối cảnh nghiệp vụ thực tế [main.tex:L248]

Mô hình sàn thương mại điện tử đa nhà bán hàng giữ vai trò hạ tầng phân phối trọng yếu đối với các doanh nghiệp nhỏ và vừa tại các quốc gia có lãnh thổ rộng lớn như Brazil. Trên nền tảng Olist — hệ sinh thái kết nối hàng nghìn tiểu thương với các kênh bán lẻ trực tuyến toàn quốc — mỗi giao dịch thương mại không phải là một sự kiện đơn lẻ tại thời điểm thanh toán, mà là một quy trình nghiệp vụ liên kết chặt chẽ giữa ba chủ thể: người tiêu dùng, nhà bán hàng và đối tác vận chuyển hậu cần. Kể từ thời điểm khách hàng khởi tạo đơn mua và thực hiện thanh toán qua thẻ tín dụng hoặc phiếu thanh toán ngân hàng, đơn hàng lần lượt chuyển dịch qua các trạng thái xác nhận thanh toán, đóng gói và bàn giao cho đơn vị vận chuyển trước thời hạn quy định, lưu thông liên bang đến địa chỉ người nhận và kết thúc bằng khảo sát mức độ hài lòng sau giao nhận.

Thực tiễn quản trị và khai thác dữ liệu trên mô hình kinh doanh này đặt ra ba thách thức lớn cả về phương diện nghiệp vụ lẫn kỹ thuật dữ liệu:

1. **Yêu cầu về giám sát đồng bộ giữa tăng trưởng quy mô giao dịch và chất lượng dịch vụ trên địa bàn rộng:** Khi sàn thương mại điện tử vận hành trên phạm vi toàn lãnh thổ Brazil với quy mô địa lý rộng lớn và phân tán, hiệu quả thực thi đơn hàng chịu tác động trực tiếp từ sự phân bố không gian giữa nguồn cung nhà bán hàng với nhu cầu tiêu thụ, chi phí vận chuyển cũng như năng lực giao nhận trên các tuyến liên bang. Nếu hệ thống thông minh kinh doanh (*BI*) chỉ dừng lại ở các chỉ số doanh thu tổng hợp mà thiếu khả năng phân tích liên kết đa chiều giữa phân bố địa lý cung – cầu, mức độ tuân thủ cam kết thời gian giao hàng và phản hồi sau mua, quá trình quản trị dễ gặp điểm mù khi đánh giá sức khỏe tăng trưởng thực chất cũng như khó phát hiện sớm các điểm nghẽn vận hành tiềm ẩn.

2. **Chênh lệch cấp độ chi tiết dữ liệu, thống nhất định nghĩa chỉ số và tốc độ truy vấn:** Trong hệ sinh thái thương mại điện tử đa gian hàng, các thực thể giao dịch tồn tại đồng thời ở nhiều cấp độ chi tiết khác nhau: một đơn hàng có thể chứa nhiều dòng mặt hàng thuộc nhiều gian hàng, đi kèm nhiều đợt thanh toán và nhiều lượt đánh giá. Việc phân tích đồng thời các góc nhìn vĩ mô (xu hướng tăng trưởng, cấu trúc thị trường theo vùng và ngành hàng) lẫn vi mô (biến động doanh số theo ngày, khung giờ, từng mã sản phẩm và hiệu suất giao nhận chi tiết) nếu thực hiện trực tiếp trên bảng giao dịch gốc hoặc các luồng tổng hợp rời rạc từ tệp phẳng rất dễ phát sinh hiện tượng nhân bản bản ghi khi kết nối bảng, cộng trùng số liệu, mâu thuẫn định nghĩa giữa các chỉ số và làm chậm đáng kể tốc độ phản hồi truy vấn. Do đó, kiến trúc dữ liệu vừa phải bảo đảm cách tính chỉ số thống nhất và độ trễ thấp, vừa sẵn sàng mở rộng thêm các bài toán khai thác mới mà không phải xây dựng lại đường ống xử lý từ đầu.
3. **Độ phức tạp của dữ liệu giao dịch biến đổi trạng thái và nhiễu dữ liệu thực tế:** Trong môi trường xử lý giao dịch trực tuyến (*OLTP*), một bản ghi đơn hàng được cập nhật nhiều lần theo từng cột mốc vòng đời, đồng thời tiềm ẩn các khuyết tật dữ liệu như phân mảnh mã định danh khách hàng, trùng lặp bản ghi đánh giá, khuyết thiếu danh mục hoặc đảo ngược trình tự thời gian giữa các khâu xử lý. Một giải pháp quản trị dữ liệu bài bản bắt buộc phải giải quyết trọn vẹn bài toán thu thập dữ liệu gia tăng, lưu vết lịch sử phiên bản, kiểm định chất lượng dữ liệu đi kèm cơ chế cách ly bản ghi vi phạm và đối soát số liệu.

### 1.1.2 Phạm vi bài toán và các mục tiêu [main.tex:L261]

Phạm vi nghiên cứu và triển khai của đồ án bao quát toàn bộ vòng đời dữ liệu thương mại điện tử đa nhà bán hàng trên bộ dữ liệu Olist tại Brazil. Thay vì khai thác trực tiếp trên các tệp dữ liệu tĩnh, hệ thống hướng tới xây dựng thành một nền tảng dữ liệu đầu-cuối vận hành theo mô hình xử lý theo lô định kỳ, tập trung vào phục vụ cho hai nhóm đối tượng chính là Ban giám đốc và Người bán. Cụ thể, đồ án hướng tới bốn mục tiêu trọng tâm sau:

- **Mục tiêu 1 — Tái lập môi trường giao dịch nguồn và thu thập dữ liệu gia tăng:** Thiết kế cơ sở dữ liệu giao dịch quan hệ (*OLTP*) kết hợp bộ tái lập sự kiện lịch sử theo đồng hồ ảo nhằm mô phỏng quá trình phát sinh và chuyển đổi trạng thái đơn hàng.
- **Mục tiêu 2 — Thiết lập khung quản trị và đảm bảo chất lượng dữ liệu trên kiến trúc Kho hồ dữ liệu:** Tổ chức kho hồ dữ liệu (*Data Lakehouse*) theo kiến trúc đa tầng Medallion gồm ba lớp dữ liệu thô (*Bronze*), dữ liệu chuẩn hóa (*Silver*) và dữ liệu tổng hợp (*Gold*) trên định dạng bảng mở hỗ trợ giao dịch ACID; áp dụng kiểm soát truy cập dựa trên vai trò (*RBAC*), chuẩn hóa quy ước dữ liệu xuyên tầng và triển khai bộ quy tắc kiểm định chất lượng dữ liệu gắn liền với vùng cách ly có khả năng truy vết nguyên bản.
- **Mục tiêu 3 — Mô hình hóa đa chiều và tối ưu hóa tầng phục vụ phân tích trực tuyến:** Chuyển đổi mô hình dữ liệu quan hệ đạt dạng chuẩn ba (*3NF*) tại tầng Silver sang lược đồ chòm sao sự kiện (*Fact Constellation / Galaxy Schema*) cho nhánh thị trường và hệ thống kho dữ liệu chuyên đề để tiền tổng hợp cho nhánh gian hàng tại tầng Gold; kết hợp cơ chế nạp và hoán đổi bảng vào hệ quản trị phân tích hướng cột nhằm bảo đảm độ trễ truy vấn thấp và không gián đoạn dịch vụ khi cập nhật dữ liệu.
- **Mục tiêu 4 — Xây dựng hệ thống trực quan hóa kép phục vụ phân tích đa chiều:** Phát triển đồng bộ bảng điều khiển điều hành thị trường (*Executive BI Dashboard*) để hỗ trợ quyết định cho Ban giám đốc, song hành cùng ứng dụng phân tích tương tác phục vụ trực tiếp Người bán trên sàn, qua đó giải quyết định lượng hệ thống câu hỏi phân tích nghiệp vụ.

## 1.2 Yêu cầu nghiệp vụ [main.tex:L272]

### 1.2.1 Chân dung người dùng mục tiêu [main.tex:L274]

Nhằm định hướng xuyên suốt việc thiết kế mô hình dữ liệu đa chiều, cơ chế cô lập quyền truy cập cũng như cách thức phân cấp thông tin trên từng giao diện báo cáo, dự án được xây dựng với mục tiêu phục vụ hai tác nhân người dùng mục tiêu là Ban giám đốc và Người bán. Hai tác nhân này sở hữu phạm vi ra quyết định, và bản chất chỉ số tài chính hoàn toàn tách biệt.

[TABLE | line: main.tex:L279-L293 | type: table | label: tab:user-personas | caption: Phân định hai tác nhân mục tiêu và nhu cầu khai thác thông tin trên nền tảng]

| **Tác nhân mục tiêu** | **Vai trò và phạm vi quyết định** | **Nhu cầu phân tích nghiệp vụ** |
|---|---|---|
| Ban giám đốc | Hoạch định chiến lược toàn sàn, phân bổ ngân sách mở rộng thị trường theo địa bàn, tái cơ cấu danh mục ngành hàng, phê duyệt chương trình giữ chân khách mua và điều tiết chất lượng mạng lưới nguồn cung. | Đánh giá quy mô và động lực tăng trưởng, định vị bang cơ hội và tuyến giao trễ nghiêm trọng, phân nhóm chiến lược ngành hàng, phân khúc khách hàng, đo độ lệch cung – cầu và sàng lọc gian hàng vùng rủi ro. |
| Người bán | Trực tiếp vận hành hoạt động kinh doanh của gian hàng độc lập trên sàn, quản lý danh mục sản phẩm, định giá bán, dự trữ tồn kho, bàn giao vận chuyển và chăm sóc khách mua của cửa hàng. | Theo dõi sát doanh thu thuần hàng hóa thực nhận từ các đơn đã giao thành công, đối chiếu sản phẩm kéo sản lượng với sản phẩm tạo doanh thu, giám sát nhịp độ đơn theo tháng/ngày/khung giờ, quản lý tệp khách nội bộ và xử lý tức thời các đơn trễ hoặc đánh giá 1–2 sao. |

### 1.2.2 Bộ câu hỏi phân tích cốt lõi [main.tex:L297]

Trên cơ sở nhu cầu ra quyết định của hai tác nhân mục tiêu, dự án xác lập bộ 8 câu hỏi phân tích cốt lõi mang mã định danh từ RQ1 đến RQ8 được trình bày tại Bảng \ref{tab:research-questions}. Trong đó, nhóm câu hỏi RQ1–RQ5 phục vụ trực tiếp Ban giám đốc trong điều hành chiến lược tăng trưởng và cân bằng thị trường toàn sàn, còn nhóm RQ6–RQ8 phục vụ trực tiếp Người bán trong tự giám sát hiệu suất kinh doanh và chất lượng vận hành ở cấp độ từng gian hàng.

[TABLE | line: main.tex:L302-L330 | type: longtable | label: tab:research-questions | caption: Danh mục câu hỏi phân tích cốt lõi gắn với hai tác nhân mục tiêu]

| **Mã** | **Câu hỏi phân tích nghiệp vụ cốt lõi** | **Tác nhân mục tiêu** | **Quyết định nghiệp vụ hỗ trợ** |
|---|---|---|---|
| **RQ1** | Quy mô giao dịch toàn sàn đang tăng trưởng hay chững lại khi đối chiếu song song theo cùng kỳ năm và quý liền kề? | Ban giám đốc | Đánh giá đúng thực chất xu hướng tăng trưởng của sàn, kịp thời hiệu chỉnh mục tiêu doanh thu, phân bổ ngân sách kinh doanh ngắn hạn. |
| **RQ2** | Nhu cầu tiêu dùng, mức độ thâm nhập thị trường phân bố như thế nào giữa 27 bang và 5 vùng kinh tế của Brazil? | Ban giám đốc | Hoạch định chiến lược mở rộng thị trường theo từng địa bàn, phân bổ ngân sách phát triển vùng/bang. |
| **RQ3** | Cơ cấu đóng góp doanh thu, tốc độ tăng trưởng, chất lượng dịch vụ phân hóa ra sao giữa các danh mục ngành hàng? | Ban giám đốc | Phân loại danh mục chiến lược để phân bổ nguồn lực, ngân sách khuyến mãi. |
| **RQ4** | Cơ cấu tệp khách hàng theo các hành vi mua sắm như thế nào? | Ban giám đốc | Xây dựng chiến lược phân khúc chăm sóc khách hàng. |
| **RQ5** | Mạng lưới nhà bán hàng phân bổ như thế nào theo quy mô doanh thu, mức độ duy trì hoạt động, cân đối cung – cầu theo vùng/ngành và chất lượng thực thi đơn hàng? | Ban giám đốc | Định hướng chính sách thu hút và phát triển đối tác bán hàng. |
| **RQ6** | Đối với từng gian hàng cụ thể, quy mô doanh thu thuần từ các đơn giao thành công, tổng lượng đơn hàng và tỷ trọng đóng góp của các danh mục, sản phẩm chủ lực biến chuyển như thế nào trong toàn kỳ hoạt động? | Người bán | Tối ưu hóa cơ cấu hàng hóa mũi nhọn và điều chỉnh chiến lược định giá sản phẩm của gian hàng. |
| **RQ7** | Doanh số và lưu lượng đơn hàng của gian hàng biến thiên ra sao theo chu kỳ tháng, ngày và các khung giờ đặt hàng trong tuần? | Người bán | Chủ động kế hoạch dự trữ tồn kho, bố trí nhân sự đóng gói theo khung giờ cao điểm và giám sát tiến độ kinh doanh định kỳ. |
| **RQ8** | Tệp khách hàng của gian hàng phân bố địa lý và phân hóa theo giá trị đóng góp ra sao, đồng thời hiệu suất giao nhận và phản hồi đánh giá của người mua diễn biến như thế nào? | Người bán | Xây dựng chính sách chăm sóc nhóm khách hàng giá trị cao của gian hàng, giám sát chất lượng giao vận và kịp thời xử lý các phản hồi chưa hài lòng từ người mua. |

### 1.2.3 Hệ thống chỉ số đo lường hiệu suất [main.tex:L333]

Để lượng hóa khách quan các câu hỏi phân tích trong Bảng \ref{tab:research-questions}, hệ thống thiết lập bộ chỉ số đo lường hiệu suất cốt lõi (*Key Performance Indicators – KPIs*). Xét trong một chu kỳ thời gian phân tích $t$, gọi $O_t$ là tập hợp toàn bộ đơn hàng phát sinh; $O_t^{\text{loss}} \subset O_t$ là tập đơn hàng rơi vào trạng thái hủy bỏ hoặc hết hàng; $O_t^{\text{valid}} = \{o \in O_t \setminus O_t^{\text{loss}} \mid \lvert I_o \rvert \ge 1\}$ là tập đơn hàng hợp lệ chứa ít nhất một dòng mặt hàng $i \in I_o$; và $O_t^{\text{deliv}} \subset O_t$ là tập đơn hàng đã giao thành công đến khách hàng với đầy đủ dấu thời gian thực nhận $\tau_o^{\text{deliv}}$ và dấu thời gian cam kết $\tau_o^{\text{est}}$. Đối với mỗi dòng mặt hàng $i \in I_o$, ký hiệu $p_i$ là giá bán niêm yết của sản phẩm và $f_i$ là cước phí vận chuyển phân bổ cho dòng mặt hàng đó (đơn vị tiền tệ là đồng Real Brazil – $\text{BRL}$).

[TABLE | line: main.tex:L340-L384 | type: longtable | label: tab:kpi-definitions | caption: Định nghĩa toán học của hệ thống chỉ số đo lường hiệu suất (KPI)]

| **Nhóm chỉ số** | **Tên chỉ số** | **Ký hiệu** | **Công thức xác định** | **Đơn vị** |
|---|---|---|---|---|
| Quy mô & Tăng trưởng | Tổng giá trị giao dịch hàng hóa | $\text{GMV}_t$ | $\displaystyle \sum_{o \in O_t^{\text{valid}}} \sum_{i \in I_o} (p_i + f_i)$ | $\text{BRL}$ |
| Quy mô & Tăng trưởng | Doanh thu của một gian hàng | $R_{s,t}^{\text{net}}$ | $\displaystyle \sum_{o \in O_{s,t}^{\text{deliv}}} \sum_{i \in I_{o,s}} p_i$ | $\text{BRL}$ |
| Quy mô & Tăng trưởng | Giá trị đơn hàng trung bình | $\text{AOV}_t$ | $\displaystyle \frac{\text{GMV}_t}{\lvert O_t^{\text{valid}} \rvert}$ | $\text{BRL}/\allowbreak\text{đơn}$ |
| Quy mô & Tăng trưởng | Tốc độ tăng trưởng kỳ | $G_{\text{YoY}},\allowbreak G_{\text{QoQ}}$ | $\displaystyle \frac{\text{GMV}_t - \text{GMV}_{t_0}}{\text{GMV}_{t_0}} \times 100\%$ | $\%$ |
| Địa lý & Thị trường | Mật độ thâm nhập đơn hàng | $P_{r,t}$ | $\displaystyle \frac{\lvert O_{r,t}^{\text{valid}} \rvert}{N_{r,\text{pop}}} \times 10^5$ | $\text{đơn}/\allowbreak 10^5\text{ dân}$ |
| Danh mục & Nguồn cung | Thị phần ngành hàng | $S_{c,t}$ | $\displaystyle \frac{\sum_{i \in I_{c,t}^{\text{valid}}} (p_i + f_i)}{\text{GMV}_t} \times 100\%$ | $\%$ |
| Danh mục & Nguồn cung | Tỷ lệ tập trung 3 nhà bán đầu | $\text{CR}_3^{(c)}$ | $\displaystyle \frac{\sum_{k=1}^{3} \text{GMV}_{s_{(k)}, c}}{\sum_{s \in \mathcal{S}_c} \text{GMV}_{s, c}} \times 100\%$ | $\%$ |
| Danh mục & Nguồn cung | Tỷ lệ duy trì nhà bán trung hạn | $\text{SRR}_{6\text{--}8}$ | $\displaystyle \frac{\lvert \{s \in \mathcal{S}_{\text{obs}} \mid A_{s,[6,8]} = 1\} \rvert}{\lvert \mathcal{S}_{\text{obs}} \rvert} \times 100\%$ | $\%$ |
| Danh mục & Nguồn cung | Độ lệch cung – cầu khu vực | $\Delta_r^{\text{SD}}$ | $\displaystyle S_r^{\text{supply}} - S_r^{\text{demand}}$ | $\text{điểm }\%$ |
| Vận hành & Hậu cần | Thời gian giao thực tế trung bình | $\overline{D}_{\text{act}}$ | $\displaystyle \frac{1}{\lvert O_t^{\text{deliv}} \rvert} \sum_{o \in O_t^{\text{deliv}}} (\tau_o^{\text{deliv}} - \tau_o^{\text{purch}})$ | $\text{ngày}$ |
| Vận hành & Hậu cần | Tỷ lệ giao hàng trễ hạn | $R_{\text{late}}$ | $\displaystyle \frac{\lvert \{o \in O_t^{\text{deliv}} \mid \tau_o^{\text{deliv}} > \tau_o^{\text{est}}\} \rvert}{\lvert O_t^{\text{deliv}} \rvert} \times 100\%$ | $\%$ |
| Vận hành & Hậu cần | Tỷ trọng cước vận chuyển | $F_{\text{ratio}}$ | $\displaystyle \frac{\sum_{o \in O_t^{\text{valid}}} \sum_{i \in I_o} f_i}{\sum_{o \in O_t^{\text{valid}}} \sum_{i \in I_o} p_i} \times 100\%$ | $\%$ |
| Vận hành & Hậu cần | Tỷ lệ đơn thất thoát / hủy | $R_{\text{loss}}$ | $\displaystyle \frac{\lvert O_t^{\text{loss}} \rvert}{\lvert O_t \rvert} \times 100\%$ | $\%$ |
| Khách hàng & Trải nghiệm | Bộ ba chỉ số phân khúc RFM \cite{hughes2012} | $(R_u,\allowbreak F_u,\allowbreak M_u)$ | $\displaystyle \begin{aligned} R_u &= \tau_{\text{snap}} - \max_{o \in O_u^{\text{valid}}} \tau_o^{\text{purch}} \\ F_u &= \lvert O_u^{\text{valid}} \rvert, \; M_u = \sum_{o \in O_u^{\text{valid}}} \text{GMV}_o \end{aligned}$ | $\text{ngày},\allowbreak \text{đơn},\allowbreak \text{BRL}$ |
| Khách hàng & Trải nghiệm | Tỷ lệ mua lại trong 90 ngày | $\text{RPR}_{90}$ | $\displaystyle \frac{\lvert \{u \in U_{\text{obs}} \mid \tau_{u,(2)}^{\text{purch}} - \tau_{u,(1)}^{\text{purch}} \le 90\} \rvert}{\lvert U_{\text{obs}} \rvert} \times 100\%$ | $\%$ |
| Khách hàng & Trải nghiệm | Điểm đánh giá & Tỷ lệ tiêu cực | $\overline{S}_{\text{rev}},\allowbreak R_{\text{neg}}$ | $\displaystyle \overline{S}_{\text{rev}} = \frac{\sum_{o \in O_t^{\text{rev}}} s_o}{\lvert O_t^{\text{rev}} \rvert}, \; R_{\text{neg}} = \frac{\lvert \{o \mid s_o \le 2\} \rvert}{\lvert O_t^{\text{rev}} \rvert}$ | $\text{sao}, \%$ |

## 1.3 Khảo sát nguồn dữ liệu [main.tex:L387]
<!-- label: sec:ch1-data-survey -->

Nhóm khảo sát nguồn dữ liệu trước khi thiết kế kiến trúc để trả lời ba câu hỏi. Thứ nhất, nguồn nào đáp ứng được bối cảnh sàn đa nhà bán hàng. Thứ hai, dữ liệu có đủ để tính 16 chỉ số tại Bảng \ref{tab:kpi-definitions} và trả lời RQ1 đến RQ8 hay không. Thứ ba, dữ liệu có những lỗi nào mà các tầng xử lý phía sau phải giải quyết. Mọi số liệu trong mục này được tính trực tiếp trên 9 tệp CSV gốc; cấu trúc chi tiết từng bảng được mô tả tại Mục \ref{sec:ch2-data-source}.

### 1.3.1 Lựa chọn nguồn dữ liệu [main.tex:L392]

Đề tài sử dụng bộ *Brazilian E-Commerce Public Dataset* do Olist công bố trên Kaggle \cite{olist2018}. Bộ dữ liệu gồm 9 tệp CSV với $52$ thuộc tính và $1.550.922$ dòng, ghi nhận $99.441$ đơn hàng đặt từ ngày 04/09/2016 đến ngày 17/10/2018. Đây là dữ liệu giao dịch thật của Olist, đã ẩn danh khách hàng, người bán và tên đối tác trong nội dung đánh giá. Bộ dữ liệu phát hành theo giấy phép CC BY-NC-SA 4.0, cho phép dùng cho mục đích học tập và nghiên cứu phi thương mại. Bảng \ref{tab:ch1-source-criteria} đối chiếu bộ dữ liệu với các tiêu chí lựa chọn của nhóm.

[TABLE | line: main.tex:L396-L416 | type: table | label: tab:ch1-source-criteria | caption: Đối chiếu bộ dữ liệu Olist với tiêu chí lựa chọn nguồn dữ liệu]

| **Tiêu chí lựa chọn** | **Đặc điểm của bộ dữ liệu Olist** |
|---|---|
| Mô hình sàn đa nhà bán hàng | $3.095$ người bán; $1.278$ đơn chứa hàng của từ hai người bán trở lên |
| Ghi lại vòng đời đơn hàng | Bảng đơn hàng có 5 cột mốc thời gian (đặt, duyệt, giao vận chuyển, khách nhận, hẹn giao); bảng đánh giá có thêm 2 cột thời gian |
| Lược đồ quan hệ nhiều bảng | 9 bảng nối với nhau qua `order_id`, `customer_id`, `product_id`, `seller_id` và tiền tố mã bưu chính |
| Có chiều không gian | Bang, thành phố và tiền tố mã bưu chính 5 chữ số cho cả khách hàng lẫn người bán; $1.000.163$ điểm tọa độ |
| Quy mô chạy được trên một máy | Khoảng $1{,}55$ triệu dòng, xử lý được trên hai cụm Docker Compose của một máy cá nhân |

Olist không có số liệu dân số và phân vùng kinh tế, nên nhóm bổ sung hai nguồn tĩnh. Nguồn thứ nhất là dân số ước tính năm 2018 của 27 bang do IBGE công bố \cite{ibge2018}, làm tròn tới $0{,}1$ triệu người và lưu trong tệp `state_population.csv`. Nguồn này là mẫu số của chỉ số mật độ thâm nhập $P_{r,t}$. Nguồn thứ hai là bảng ánh xạ 27 bang vào 5 vùng theo phân vùng của IBGE: *Sudeste*, *Sul*, *Nordeste*, *Centro-Oeste* và *Norte*.

### 1.3.2 Mức độ đáp ứng yêu cầu phân tích [main.tex:L420]

Dữ liệu Olist kết hợp hai nguồn IBGE đủ để tính toàn bộ 16 chỉ số và trả lời cả 8 câu hỏi phân tích. Một số câu hỏi chỉ được đáp ứng kèm điều kiện, chi tiết tại Bảng \ref{tab:ch1-rq-coverage}.

[TABLE | line: main.tex:L425-L453 | type: longtable | label: tab:ch1-rq-coverage | caption: Mức độ đáp ứng của nguồn dữ liệu đối với từng câu hỏi phân tích]

| **Mã** | **Dữ liệu cần có** | **Bảng nguồn** | **Đánh giá và điều kiện** |
|---|---|---|---|
| **RQ1** | Thời điểm đặt, trạng thái đơn, giá bán, phí vận chuyển | `orders`, `order_items` | Đủ. Hai đầu chuỗi thời gian có rất ít đơn nên cần quy tắc chọn kỳ báo cáo |
| **RQ2** | Bang và thành phố của khách, dân số, vùng kinh tế | `customers`, `geolocation`, dân số IBGE | Đủ sau khi bổ sung dân số và bảng ánh xạ vùng |
| **RQ3** | Danh mục, tên danh mục tiếng Anh, điểm đánh giá, trạng thái hủy | `products`, `product_category_name_translation`, `order_reviews`, `orders` | Đủ. $610$ sản phẩm thiếu danh mục; 2 danh mục không có bản dịch |
| **RQ4** | Định danh người mua, thanh toán, đánh giá | `customers`, `order_payments`, `order_reviews` | Đủ. Định danh người mua là `customer_unique_id`; chỉ $2.997$ khách ($3{,}1\%$) đặt từ hai đơn trở lên |
| **RQ5** | Vị trí người bán, doanh thu theo người bán, mốc giao hàng | `sellers`, `order_items`, `orders` | Đủ. Người bán chỉ có mặt ở $23/27$ bang; $79{,}5\%$ người bán có dưới $30$ đơn trong toàn bộ dữ liệu |
| **RQ6** | Giá bán theo người bán trên đơn đã giao, mã và danh mục sản phẩm | `order_items`, `orders`, `products` | Đủ. Dữ liệu không có tên sản phẩm, chỉ có mã và danh mục |
| **RQ7** | Thời điểm đặt hàng tới giây | `orders` | Đủ để phân tích theo tháng, ngày, thứ và giờ |
| **RQ8** | Vị trí khách, mốc giao và hẹn giao, điểm đánh giá | `customers`, `orders`, `order_reviews` | Đủ có điều kiện. Đánh giá gắn với đơn, không gắn với người bán: $1.278$ đơn nhiều người bán dùng chung một đánh giá |

Bộ dữ liệu không có giá vốn, lợi nhuận, tồn kho, lượt truy cập và hàng hoàn trả. Vì vậy, các chỉ số tài chính tại Bảng \ref{tab:kpi-definitions} chỉ đo doanh thu ($\text{GMV}_t$ và $R_{s,t}^{\text{net}}$), không đo lợi nhuận. Hệ thống cũng không tính tỷ lệ chuyển đổi hay vòng quay tồn kho.

### 1.3.3 Đánh giá chất lượng dữ liệu [main.tex:L458]

Nhóm lập hồ sơ dữ liệu trên 9 tệp CSV theo các chiều chất lượng dữ liệu của DAMA-DMBOK \cite{dama2017}. Kết quả tổng hợp tại Bảng \ref{tab:ch1-dq-profile}. Các lỗi về thứ tự mốc thời gian chỉ ảnh hưởng tới quá trình mô phỏng và được trình bày riêng tại Bảng \ref{tab:ch2-data-quirks}.

[TABLE | line: main.tex:L463-L498 | type: longtable | label: tab:ch1-dq-profile | caption: Kết quả lập hồ sơ chất lượng dữ liệu trên 9 tệp CSV gốc]

| **Chiều chất lượng** | **Phát hiện** | **Quy mô** |
|---|---|---|
| Tính đầy đủ | Đơn thiếu ngày duyệt, ngày giao vận chuyển, ngày khách nhận (chủ yếu do đơn bị hủy hoặc chưa tới bước đó) | $160$; $1.783$; $2.965$ đơn |
|  | Sản phẩm thiếu danh mục cùng 3 thuộc tính mô tả | $610$ sản phẩm |
|  | Sản phẩm thiếu khối lượng và kích thước | $2$ sản phẩm |
|  | Đánh giá không có nội dung nhận xét; không có tiêu đề | $58{,}7\%$; $88{,}3\%$ |
| Tính duy nhất | Mã `customer_id` sinh mới theo từng đơn | $99.441$ mã cho $96.096$ người mua |
|  | Mã `review_id` lặp lại; đơn có từ hai đánh giá | $814$ dòng; $547$ đơn |
|  | Bảng tọa độ có dòng trùng hoàn toàn | $261.831$ dòng |
|  | Nhiều điểm tọa độ cho một tiền tố mã bưu chính (trung vị $29$ điểm) | $19.015$ tiền tố |
| Tính toàn vẹn tham chiếu | Đơn không có dòng hàng; không có thanh toán; không có đánh giá | $775$; $1$; $768$ đơn |
|  | Mã bưu chính không có trong bảng tọa độ | $278$ khách; $7$ người bán |
|  | Danh mục không có trong bảng dịch (`pc_gamer`, `portateis_cozinha_e_preparadores_de_alimentos`) | $2$ danh mục |
| Tính nhất quán | Một tiền tố mã bưu chính có nhiều cách viết tên thành phố (dấu, chữ hoa) | $8.556$ tiền tố |
|  | Tổng thanh toán lệch tổng giá bán và phí vận chuyển quá $1$ BRL | $249$ đơn |
| Tính hợp lệ | Điểm tọa độ nằm ngoài khung lãnh thổ Brazil | $42$ điểm |
|  | Phương thức thanh toán `not_defined`; khoản thanh toán bằng $0$ BRL | $3$; $9$ dòng |
| Độ phủ thời gian | Tháng 11/2016 không có đơn; tháng 12/2016 có 1 đơn; cả năm 2016 có $329$ đơn | 3 tháng thưa đầu chuỗi |
|  | Tháng 9 và tháng 10/2018 chỉ có $20$ đơn, so với $6.512$ đơn của tháng 8/2018 | 2 tháng thưa cuối chuỗi |

Dữ liệu phân bố lệch mạnh theo địa lý. Bang São Paulo chiếm $41{,}98\%$ số đơn và $59{,}74\%$ số người bán. Năm bang ít đơn nhất chỉ có từ $46$ (Roraima) đến $253$ (Rondônia) đơn. Bốn bang Alagoas, Amapá, Roraima và Tocantins không có người bán nào.

Hành vi mua và trải nghiệm cũng tập trung vào một số giá trị. Thẻ tín dụng xuất hiện trong $76{,}9\%$ số đơn. Mỗi đơn có trung bình $1{,}14$ dòng hàng, phí vận chuyển bằng $16{,}6\%$ tổng giá bán. Điểm đánh giá trung bình là $4{,}09$ sao, với $57{,}8\%$ đánh giá 5 sao và $11{,}5\%$ đánh giá 1 sao. Trong các đơn đã giao, thời gian giao trung bình là $12{,}6$ ngày và $6{,}8\%$ đơn nhận hàng sau ngày hẹn giao.

### 1.3.4 Định hướng thiết kế rút ra từ khảo sát [main.tex:L505]

Mỗi phát hiện ở hai mục trước dẫn tới một quyết định thiết kế cụ thể, tổng hợp tại Bảng \ref{tab:ch1-survey-decisions}. Các quyết định này được hiện thực ở Chương 2 đến Chương 5.

[TABLE | line: main.tex:L510-L540 | type: longtable | label: tab:ch1-survey-decisions | caption: Quyết định thiết kế rút ra từ kết quả khảo sát nguồn dữ liệu]

| **Phát hiện khảo sát** | **Quyết định thiết kế** | **Chương** |
|---|---|---|
| Mỗi dòng CSV chỉ lưu trạng thái cuối cùng của đơn hàng | Tách đơn hàng thành chuỗi sự kiện và phát lại vào MySQL theo đồng hồ ảo để sinh dữ liệu thêm mới và cập nhật | 2 |
| `customer_id` sinh mới theo từng đơn | Chiều khách hàng lấy khóa tự nhiên là `customer_unique_id` | 3 |
| Sản phẩm thiếu danh mục; danh mục thiếu bản dịch | Gán danh mục `unknown`; bổ sung bản dịch cho 2 danh mục còn thiếu | 3 |
| Bảng tọa độ trùng lặp, tên thành phố viết nhiều cách | Gộp về một dòng cho mỗi tiền tố mã bưu chính, lấy trung bình tọa độ và chuẩn hóa tên thành phố | 3 |
| Mốc thời gian đảo thứ tự; `review_id` lặp lại | Loại đơn vi phạm sáu luật thứ tự thời gian A1-A6; khử trùng đánh giá theo `review_id` | 4 |
| Hai đầu chuỗi thời gian có rất ít đơn | Tháng báo cáo là tháng mới nhất có số đơn hợp lệ từ $10\%$ tháng cao nhất trở lên. Trên dữ liệu đầy đủ, kỳ này là 01-08/2018 ($53.530$ đơn hợp lệ), cùng kỳ năm trước là 01-08/2017 ($22.562$ đơn) | 4, 5 |
| Bang, ngành và người bán quy mô nhỏ cho chỉ số dao động lớn | Đặt ngưỡng tối thiểu: bang từ $100$ đơn ở cùng kỳ năm trước, ngành từ $0{,}5\%$ thị phần, người bán từ $30$ đơn mới được xếp tầng điểm đánh giá | 4, 5 |
| Chỉ $3{,}1\%$ khách đặt từ hai đơn trở lên | Điểm tần suất $F$ trong RFM dùng mốc cố định $1$, $2$, $3$, $4$, $5{+}$ đơn thay cho ngũ phân vị | 4 |
| Thiếu dân số và vùng kinh tế | Bổ sung dân số 2018 và bảng ánh xạ vùng của IBGE làm dữ liệu tĩnh tại tầng Gold | 4 |

## 1.4 Kiến trúc tổng thể hệ thống [main.tex:L543]
<!-- label: sec:ch1-overall-architecture -->

Nền tảng được thiết kế theo kiến trúc dữ liệu đầu-cuối tách biệt giữa hệ thống phát sinh giao dịch nguồn, hạ tầng kho hồ dữ liệu phân tầng và tầng phục vụ phân tích trực quan. Toàn bộ luồng dữ liệu vận hành khép kín qua bốn lớp chức năng liên hoàn được minh họa trên Hình \ref{fig:ch1-overall-arch}.

[FIGURE | line: main.tex:L548-L553 | label: fig:ch1-overall-arch | file: assets/pipeline.jpg | caption: Kiến trúc tổng thể nền tảng quản trị dữ liệu và phân tích trực quan Olist]

1. **Lớp nguồn dữ liệu và vùng tiếp nhận:** Bộ mô phỏng sự kiện tái lập chuỗi giao dịch lịch sử vào cơ sở dữ liệu quan hệ MySQL OLTP. Hệ thống điều phối Apache Airflow tự động thu thập dữ liệu và lưu dưới định dạng Parquet vào vùng tiếp nhận của kho lưu trữ. Cụ thể, các bảng giao dịch được trích xuất tăng dần mỗi 15 phút dựa trên thời điểm cập nhật mới nhất, các bảng danh mục được sao chép toàn bộ hằng ngày, và một luồng kiểm tra chạy mỗi giờ để đối soát, bảo đảm không bỏ sót dữ liệu.

2. **Lớp lưu trữ và quản trị siêu dữ liệu:** Data lakehouse áp dụng nguyên lý tách biệt hoàn toàn giữa lưu trữ và tính toán. Toàn bộ tệp dữ liệu vật lý được lưu giữ trên cụm lưu trữ đối tượng phân tán MinIO Lakehouse, trong khi định dạng bảng mở Apache Iceberg v2 kết hợp cùng dịch vụ danh mục Iceberg REST Catalog và PostgreSQL quản lý lược đồ, phân vùng và các phiên bản ảnh chụp nhanh, bảo đảm tính toàn vẹn giao dịch ACID.

3. **Lớp xử lý Medallion và quản trị chất lượng dữ liệu:** Được điều phối lệch pha theo giờ thông qua Airflow và thực thi phân tán trên cụm Apache Spark theo ba tầng dữ liệu:
   - *Tầng Bronze:* Tiếp nhận dữ liệu thô nguyên trạng ở chế độ append-only, chống trùng lặp theo tệp nguồn và gắn siêu dữ liệu đối soát.
   - *Tầng Silver và vùng cách ly:* Khử trùng lặp, ép kiểu và chuẩn hóa thành mô hình thực thể 3NF; đồng thời tách riêng các bản ghi vi phạm quy tắc chất lượng (khuyết thiếu khóa, đảo ngược dòng thời gian đơn hàng, bản ghi mồ côi) sang bảng cách ly chuyên biệt để phục vụ rà soát.
   - *Tầng Gold:* Chuyển đổi dữ liệu chuẩn hóa thành hai phân hệ phục vụ riêng biệt gồm $8$ bảng lược đồ hình sao cho thị trường toàn sàn và $27$ bảng tổng hợp hiệu suất cho từng gian hàng.

4. **Lớp truy vấn và phục vụ trực quan hóa:** Dữ liệu tầng Gold được nạp nguyên tử vào cơ sở dữ liệu hướng cột hiệu năng cao ClickHouse để phục vụ đồng thời hai ứng dụng khai thác: bảng điều khiển điều hành thị trường trên Power BI Desktop và ứng dụng giám sát vận hành gian hàng trên Streamlit. Song song đó, động cơ truy vấn phân tán Trino kết nối trực tiếp với danh mục Iceberg cho phép thực hiện các truy vấn SQL khám phá dữ liệu và đối soát xuyên suốt các tầng.

# Chương 2. Nguồn dữ liệu và mô phỏng quá trình phát sinh dữ liệu [main.tex:L576]

Chương này trình bày về nguồn dữ liệu và quá trình dữ liệu được phát sinh trên hạ tầng lưu trữ đối tượng nguồn. Trong thực tiễn vận hành nền tảng thương mại điện tử đa nhà bán hàng, dữ liệu phân tích không tồn tại sẵn dưới dạng các tập tệp tĩnh hoàn chỉnh mà biến thiên liên tục thông qua các giao dịch đặt mua, phê duyệt thanh toán, điều vận và đánh giá sau bán trên hệ quản trị cơ sở dữ liệu xử lý giao dịch trực tuyến (*OLTP*), trước khi được đường ống thu thập dữ liệu trích xuất theo chu kỳ. Phân hệ nguồn của nền tảng tái hiện trung thực dòng phả hệ dữ liệu này từ bộ dữ liệu lịch sử công khai của Olist, qua đó cung cấp luồng dữ liệu đa phiên bản sát thực tế làm đầu vào cho khung quản trị chất lượng dữ liệu và đường ống biến đổi kho hồ dữ liệu phân tầng.

## 2.1 Nguồn dữ liệu [main.tex:L580]
<!-- label: sec:ch2-data-source -->

### 2.1.1 Bộ dữ liệu Olist [main.tex:L582]

Nguồn dữ liệu là bộ *Brazilian E-Commerce Public Dataset* do Olist công bố trên Kaggle, phản ánh hoạt động giao dịch thực tế trên mạng lưới kết nối các doanh nghiệp vừa và nhỏ với những sàn thương mại điện tử lớn tại Brazil. Bộ nguồn dữ liệu bao gồm $9$ tập thực thể với tổng quy mô $1.550.922$ bản ghi, bao phủ $99.441$ đơn hàng phát sinh trong giai đoạn từ ngày 04/09/2016 đến ngày 17/10/2018 của $96.096$ khách hàng, $3.095$ nhà bán hàng và $32.951$ mã sản phẩm.

Dữ liệu phản ánh vòng đời của một đơn hàng: khách đặt hàng và thanh toán, thanh toán được duyệt, người bán giao hàng cho đơn vị vận chuyển, khách nhận hàng và sau đó trả lời khảo sát đánh giá. Mỗi bước để lại một mốc thời gian trong dữ liệu. Chuỗi mốc thời gian này cho phép tái hiện quá trình một đơn hàng được tạo ra và thay đổi theo thời gian, và là lý do bộ dữ liệu phù hợp để mô phỏng một hệ thống đang vận hành thay vì chỉ nạp một ảnh chụp tĩnh.

### 2.1.2 Cấu trúc dữ liệu [main.tex:L588]

Trong lược đồ cơ sở dữ liệu nguồn, bảng `orders` đóng vai trò thực thể trung tâm: mỗi đơn hàng thuộc về một khách hàng thông qua khóa `customer_id`, đồng thời liên kết theo quan hệ một–nhiều với các bản ghi mặt hàng trong đơn, thanh toán và đánh giá qua khóa `order_id`; bên cạnh đó, từng dòng mặt hàng tiếp tục tham chiếu tới một sản phẩm và một nhà bán hàng tương ứng. Dựa trên đặc tính biến động dữ liệu, các bảng trong hệ thống được phân thành hai nhóm chức năng (Bảng \ref{tab:ch2-olist-tables}). Nhóm bảng giao dịch liên tục phát sinh bản ghi mới và cập nhật trạng thái xuyên suốt vòng đời đơn hàng, do đó được mô phỏng phát sinh tuần tự và thu thập theo cơ chế gia tăng; ngược lại, nhóm bảng danh mục tham chiếu có dữ liệu tương đối ổn định nên được khởi tạo ban đầu một lần và chụp nhanh toàn phần định kỳ.

[TABLE | line: main.tex:L592-L612 | type: table | label: tab:ch2-olist-tables | caption: Phân nhóm các bảng trong bộ dữ liệu nguồn Olist theo đặc tính biến động]

| **Bảng dữ liệu** | **Nhóm thực thể** | **Số dòng** | **Nội dung lưu trữ** |
|---|---|---|---|
| `orders` | Giao dịch | $99.441$ | Trạng thái và 5 mốc thời gian của đơn hàng |
| `order_items` | Giao dịch | $112.650$ | Sản phẩm trong đơn, đơn giá, phí vận chuyển |
| `order_payments` | Giao dịch | $103.886$ | Các đợt và phương thức thanh toán |
| `order_reviews` | Giao dịch | $99.224$ | Điểm đánh giá và nhận xét của khách mua |
| `customers` | Giao dịch | $99.441$ | Khách hàng theo từng đơn và vị trí địa lý |
| `products` | Tham chiếu | $32.951$ | Danh mục, kích thước và khối lượng sản phẩm |
| `sellers` | Tham chiếu | $3.095$ | Người bán và vị trí đặt kho |
| `geolocation` | Tham chiếu | $1.000.163$ | Điểm tọa độ theo tiền tố mã bưu chính |
| `product_category_name_translation` | Tham chiếu | $71$ | Từ điển dịch tên danh mục sang tiếng Anh |

Lưu ý, bảng `customers` thuộc nhóm bảng giao dịch vì hệ thống nguồn của Olist sinh mới một mã `customer_id` cho mỗi đơn hàng, trong khi danh tính thực tế của khách hàng nằm ở trường `customer_unique_id`.

### 2.1.3 Đặc điểm dữ liệu ảnh hưởng tới mô phỏng [main.tex:L617]

Các tệp dữ liệu gốc được khảo sát kỹ lưỡng nhằm nhận diện những đặc điểm có thể làm quá trình phát lại sai lệch; phần phân tích khám phá nghiệp vụ đầy đủ sẽ được đề cập chi tiết tại Chương 5. Đặc điểm nổi bật nhất là lượng đơn hàng phân bố rất lệch theo thời gian (Hình \ref{fig:ch2-orders-timeline}): cả năm 2016 chỉ có $329$ đơn, trong khi tháng 11/2017 đạt $7.544$ đơn và riêng ngày Black Friday 24/11/2017 phát sinh tới $1.176$ đơn. Tốc độ mô phỏng vì vậy được tính theo thời gian dữ liệu chứ không theo số lượng đơn cố định, nhằm bảo toàn nguyên vẹn tính mùa vụ của hệ thống nguồn.

[FIGURE | line: main.tex:L621-L626 | label: fig:ch2-orders-timeline | file: assets/ch2-orders-timeline.pdf | caption: Phân bố đơn hàng theo tháng đặt mua trên `olist_orders_dataset.csv` ($99.441$ đơn, 09/2016 – 10/2018)]

Các đặc điểm còn lại liên quan trực tiếp đến tính nhất quán của mốc thời gian, trạng thái vòng đời và cấu trúc khóa định danh. Chúng được tổng hợp trong Bảng \ref{tab:ch2-data-quirks} cùng phương án xử lý tương ứng tại tầng mô phỏng và thu nhận.

[TABLE | line: main.tex:L630-L654 | type: table | label: tab:ch2-data-quirks | caption: Các đặc điểm dị thường của dữ liệu gốc ảnh hưởng tới mô phỏng và cơ chế xử lý]

| **Đặc điểm dữ liệu** | **Quy mô ghi nhận** | **Cách thức xử lý tại tầng nguồn** |
|---|---|---|
| Mốc thời gian không theo thứ tự nghiệp vụ | $1.359$ đơn giao vận chuyển trước khi duyệt; $23$ đơn nhận hàng trước khi giao vận chuyển | Quy tắc trạng thái chỉ tiến một chiều (Mục \ref{sec:ch2-anomaly-handling}) |
| Mốc sự kiện sớm hơn thời điểm đặt hàng | $229$ sự kiện | Kéo thời điểm phát về lúc đặt mua, giữ nguyên giá trị cột gốc (Mục \ref{sec:ch2-anomaly-handling}) |
| Trạng thái không gắn mốc thời gian riêng (hủy, hết hàng, xuất hóa đơn, đang xử lý) | $1.849$ đơn hàng | Phát sự kiện kết thúc `TERMINAL` (Mục \ref{sec:ch2-anomaly-handling}) |
| Đơn mang trạng thái đã giao nhưng thiếu ngày giao | $8$ đơn hàng | Phát sự kiện giao khách tại mốc ngày giao dự kiến |
| Mã `review_id` không duy nhất | $814$ dòng trùng mã đánh giá | Bổ sung khóa thay thế tự tăng và ràng buộc cặp khóa (Mục \ref{sec:ch2-oltp-design}) |
| Quan hệ tham chiếu không đầy đủ | $775$ đơn không có dòng sản phẩm; $278$ khách không có tọa độ mã vùng | Không áp đặt ràng buộc khóa ngoại mà dữ liệu thật không thỏa mãn (Mục \ref{sec:ch2-oltp-design}) |
| Bảng địa lý quy mô lớn, ít biến động | Khoảng $1\text{ triệu}$ dòng | Chụp nhanh toàn bộ hằng ngày (Mục \ref{sec:ch2-ref-snapshot}) |

## 2.2 Bài toán mô phỏng và kiến trúc tổng quan [main.tex:L657]

### 2.2.1 Mục tiêu và yêu cầu [main.tex:L659]

Nếu các tệp CSV được nạp thẳng vào *lakehouse*, *pipeline* chỉ chạy một lần trên dữ liệu đã hoàn chỉnh và bỏ qua những bài toán cốt lõi của hệ thống thực tế: chỉ lấy phần dữ liệu mới, xử lý bản ghi bị cập nhật sau khi đã nạp (một đơn được thu nhận khi vừa tạo, vài ngày sau mới chuyển sang đã giao) và dữ liệu đến muộn như đánh giá của khách. Mục tiêu của phần mô phỏng là tái hiện đúng tình huống dữ liệu từ một hệ thống thương mại điện tử đang vận hành đi vào *lakehouse*, để các tầng phía sau được xây dựng và kiểm chứng trong điều kiện gần thực tế.

Từ mục tiêu này, hệ thống phải trung thực với dữ liệu gốc khi đã phát lại hết, cho dữ liệu xuất hiện đúng trình tự với cả thao tác thêm mới lẫn cập nhật, và cho phép điều chỉnh tốc độ, tạm dừng hay tiếp tục. Hệ thống cũng phải chịu được lỗi mà không mất hay trùng dữ liệu ngoài kiểm soát, bảo đảm mọi dòng ở phiên bản hiện hành đều được thu nhận và việc thiếu dữ liệu phải được phát hiện. Cuối cùng, nguồn phải tách biệt với hệ thống phân tích và chỉ giao tiếp qua cơ sở dữ liệu nghiệp vụ, giống như một website thật không phụ thuộc vào kho dữ liệu phía sau.

### 2.2.2 Kiến trúc tổng quan [main.tex:L665]

Kiến trúc gồm hai vùng nối với nhau qua cơ sở dữ liệu nghiệp vụ MySQL (Hình \ref{fig:ch2-source-ingest-arch}). Vùng hệ thống nguồn gồm dữ liệu CSV gốc, bộ nạp dữ liệu tham chiếu, bộ tiền xử lý tạo bảng sự kiện và bộ mô phỏng. Vùng thu nhận gồm ba luồng công việc (*DAG*) của Apache Airflow ghi dữ liệu dạng Parquet lên vùng Bronze trên kho lưu trữ đối tượng MinIO.

[FIGURE | line: main.tex:L669-L674 | label: fig:ch2-source-ingest-arch | file: assets/ch2-source-ingest-arch.pdf | caption: Kiến trúc hệ thống nguồn giả lập và tầng thu nhận]

Ba lựa chọn kiến trúc quyết định tính thực tế của mô phỏng:

- **Cơ sở dữ liệu quan hệ** được dùng làm ranh giới giữa hai vùng vì đây là nơi website thương mại điện tử thường lưu giao dịch, đồng thời hỗ trợ cả truy vấn tăng dần lẫn bắt thay đổi từ nhật ký giao dịch (*Change Data Capture – CDC*).
- **Bộ mô phỏng** là một tiến trình nền độc lập chứ không phải tác vụ của Airflow, vì website thật vẫn hoạt động khi hệ thống phân tích gặp sự cố.
- **Bảng sự kiện** được tính trước và lưu thành tệp Parquet, tách công việc chuẩn bị nặng và cần tự kiểm tra khỏi công việc phát lại nhẹ và lặp lại nhiều lần, đồng thời bảo đảm cùng một tệp luôn cho cùng một kết quả.

## 2.3 Thiết kế cơ sở dữ liệu nghiệp vụ [main.tex:L684]
<!-- label: sec:ch2-oltp-design -->

Cơ sở dữ liệu nghiệp vụ giữ nguyên lược đồ quan hệ chuẩn hóa của Olist, gồm năm bảng giao dịch, bốn bảng tham chiếu và một bảng điều khiển `sim_state` lưu trữ thời điểm ảo đã phát, tốc độ phát và trạng thái vận hành của bộ mô phỏng. Việc đặt trạng thái điều khiển ngay trong cơ sở dữ liệu giao dịch cho phép ghi nhận con trỏ đồng hồ cùng một giao dịch ACID với dữ liệu nghiệp vụ (Mục \ref{sec:ch2-virtual-clock}) và cho phép tạm dừng hoặc tiếp tục bộ mô phỏng an toàn chỉ bằng thao tác cập nhật một dòng trạng thái. Các cột giá trị tiền tệ sử dụng kiểu thập phân chính xác `DECIMAL(10,2)` để tổng tiền đối chiếu khớp tuyệt đối với dữ liệu gốc.

Quyết định thiết kế quan trọng nhất tại tầng OLTP là **tách biệt tường minh hai hệ quy chiếu thời gian**:
- **Thời gian nghiệp vụ (*Business Time*):** Các cột ngày đặt mua, ngày duyệt, ngày giao vận chuyển, ngày khách nhận và ngày hẹn giao giữ nguyên giá trị lịch sử giai đoạn 2016–2018 của tệp CSV gốc.
- **Thời gian hệ thống (*System Wall-Clock Time*):** Gồm hai cột kiểm toán `created_at` và `updated_at` trên mọi bảng giao dịch, do máy chủ MySQL tự động gán theo đồng hồ thực lúc thực thi câu lệnh và tự động cập nhật mỗi khi bản ghi thay đổi. Chỉ thời gian hệ thống mới phản ánh chính xác bản ghi nào vừa phát sinh hoặc chuyển đổi trạng thái, do đó `updated_at` đóng vai trò căn cứ duy nhất cho cơ chế thu nhận tăng dần (Mục \ref{sec:ch2-bronze-ingest}).

Thuộc tính `updated_at` được tối ưu hóa chuyên biệt cho vai trò con trỏ thu nhận: cơ chế tự động gán ở mức hệ quản trị triệt tiêu nguy cơ câu lệnh ứng dụng quên đánh dấu thay đổi; độ phân giải cấp mili-giây (`TIMESTAMP(3)`) phân biệt rõ thứ tự các phiên bản cập nhật liên tiếp của cùng một dòng; chỉ mục cây cân bằng (`idx_upd`) giúp truy vấn cửa sổ thời gian không phải quét toàn bảng; và máy chủ cơ sở dữ liệu được khóa cố định ở múi giờ chuẩn UTC nhằm bảo đảm phép so sánh mốc thời gian nhất quán giữa mọi thành phần.

Về cấu trúc khóa, các bảng giữ nguyên khóa nghiệp vụ gốc để các tầng sau nhận diện chính xác chuỗi phiên bản của cùng một thực thể. Riêng bảng đánh giá (`order_reviews`) và bảng tọa độ địa lý (`geolocation`) sử dụng khóa chính thay thế tự tăng do dữ liệu gốc không có khóa tự nhiên đơn lẻ duy nhất; trên bảng đánh giá, cặp thuộc tính (`review_id`, `order_id`) được áp đặt ràng buộc duy nhất (`UNIQUE`) để chống ghi trùng khi phát lại. Lược đồ chỉ khai báo khóa ngoại vật lý từ bảng đơn hàng tới bảng khách hàng và chủ động không áp đặt những ràng buộc khóa ngoại mà dữ liệu thực tế không thỏa mãn (như đã chỉ ra tại Bảng \ref{tab:ch2-data-quirks}); tính đầy đủ của toàn bộ dữ liệu nạp được bảo chứng bằng quy trình đối chiếu trực tiếp với CSV tại Mục \ref{sec:ch2-verification}.

Mỗi tác nhân truy cập cơ sở dữ liệu được cấp phát một tài khoản riêng biệt theo vai trò: bộ mô phỏng sử dụng tài khoản `sim_rw` có quyền đọc – ghi dữ liệu, trong khi Airflow sử dụng tài khoản `etl_ro` chỉ có duy nhất quyền truy vấn đọc (`SELECT`), bảo đảm tầng thu nhận hoàn toàn không thể làm biến đổi dữ liệu nguồn. Ngoài ra, nhật ký nhị phân (*binlog*) chế độ mức dòng (`ROW`) được kích hoạt sẵn để hệ thống có thể nâng cấp liền mạch từ nạp tăng dần theo dấu thời gian lên kiến trúc CDC thời gian thực mà không cần khởi tạo lại cơ sở dữ liệu.

## 2.4 Mô phỏng quá trình phát sinh dữ liệu [main.tex:L702]

### 2.4.1 Mô hình hóa đơn hàng thành chuỗi sự kiện [main.tex:L704]

Một bản ghi đơn hàng trong tệp CSV gốc chỉ là ảnh chụp trạng thái cuối cùng của đơn hàng đó; nếu phát lại nguyên dòng ngay tại thời điểm đặt mua, đơn hàng sẽ xuất hiện tức thì với trạng thái đã giao cùng ngày nhận hàng nằm ở tương lai mà không hề sinh ra bất kỳ thao tác cập nhật trạng thái nào. Vì vậy, bộ tiền xử lý phân rã mỗi đơn hàng thành một chuỗi sự kiện rời rạc gắn với từng mốc thời gian hiện hữu trong dữ liệu. Khi hợp nhất sự kiện của toàn bộ đơn hàng và sắp xếp theo trật tự thời gian (ưu tiên thứ hạng nghiệp vụ nếu trùng mốc giây), hệ thống thu được nhật ký hoạt động hoàn chỉnh của sàn gồm **$493.937$ sự kiện** thuộc sáu loại như thống kê trong Bảng \ref{tab:ch2-event-kinds}.

[TABLE | line: main.tex:L708-L732 | type: table | label: tab:ch2-event-kinds | caption: Phân loại sáu nhóm sự kiện vòng đời đơn hàng trong nhật ký phát lại (`events.parquet`)]

| **Loại sự kiện** | **Tác động lên cơ sở dữ liệu nghiệp vụ** | **Trạng thái đơn thiết lập** | **Số lượng** |
|---|---|---|---|
| `PURCHASE` | Thêm mới khách hàng, đơn hàng, các dòng mặt hàng và thanh toán | `created` | $99.441$ |
| `APPROVED` | Cập nhật mốc thời gian duyệt thanh toán | `approved` | $99.281$ |
| `SHIPPED` | Cập nhật mốc thời gian bàn giao nhà vận chuyển | `shipped` | $97.658$ |
| `DELIVERED` | Cập nhật mốc thời gian giao hàng tới khách mua | `delivered` | $96.484$ |
| `REVIEW` | Thêm mới bản ghi đánh giá của khách hàng | Giữ nguyên trạng thái | $99.224$ |
| `TERMINAL` | Ghi đè trạng thái kết thúc cuối cùng theo tệp CSV gốc | `canceled`, `unavailable`, `invoiced` hoặc `processing` | $1.849$ |
| **Tổng cộng** | **Toàn bộ lịch sử biến đổi trạng thái giao dịch** | – | $\mathbf{493.937}$ |

Sự kiện đặt hàng (`PURCHASE`) ghi đồng thời thông tin khách hàng, đơn hàng, danh mục mặt hàng và thanh toán trong cùng một giao dịch nguyên tử tương tự thao tác thanh toán giỏ hàng trên website; tại thời điểm này các cột ngày duyệt và ngày giao đều để rỗng (`NULL`) cho tới khi sự kiện tương ứng tới hạn. Các sự kiện duyệt đơn (`APPROVED`) và giao vận (`SHIPPED`, `DELIVERED`) cập nhật trực tiếp trên cùng dòng đơn hàng đó, sinh ra nhiều phiên bản lịch sử của cùng một bản ghi theo thời gian. Sự kiện đánh giá (`REVIEW`) được định thời tại lúc khách trả lời khảo sát — thường diễn ra nhiều ngày sau khi nhận hàng — trở thành trường hợp điển hình tự nhiên của bài toán dữ liệu đến muộn (*Late-Arriving Data*).

### 2.4.2 Xử lý bất thường về thời gian và trạng thái [main.tex:L736]
<!-- label: sec:ch2-anomaly-handling -->

Các mốc thời gian không tuân theo trật tự nghiệp vụ chuẩn được xử lý tại tầng nguồn bằng quy tắc **“trạng thái chỉ tiến, không lùi”** (Hình \ref{fig:ch2-status-lifecycle}). Các trạng thái trong vòng đời chuẩn được gán thứ hạng tăng dần; mỗi sự kiện khi phát lại luôn ghi nhận giá trị mốc thời gian tương ứng của nó vào cột dữ liệu, nhưng chỉ cập nhật cột trạng thái đơn nếu trạng thái đích có thứ hạng cao hơn trạng thái hiện tại. Chẳng hạn, đối với $1.359$ đơn hàng có mốc bàn giao vận chuyển sớm hơn mốc duyệt thanh toán, sự kiện `APPROVED` đến muộn hơn vẫn điền đầy đủ ngày duyệt nhưng không kéo lùi đơn hàng từ trạng thái `shipped` quay về `approved`. Do biểu thức so sánh thứ hạng nằm trực tiếp bên trong câu lệnh `UPDATE` của SQL, thao tác kiểm tra và ghi diễn ra hoàn toàn nguyên tử, vừa bảo toàn nguyên vẹn giá trị dấu thời gian gốc của bộ dữ liệu vừa duy trì tính hợp lý của máy trạng thái.

[FIGURE | line: main.tex:L741-L746 | label: fig:ch2-status-lifecycle | file: assets/ch2-status-lifecycle.pdf | caption: Cơ chế chuyển tiếp trạng thái đơn hàng chỉ tiến một chiều và nhánh kết thúc `TERMINAL` trong bộ mô phỏng]

Đối với nhóm trạng thái không có cột mốc thời gian riêng biệt trong lược đồ gốc, bộ tiền xử lý chạy mô phỏng thử vòng đời của từng đơn và đối chiếu trạng thái đạt được với tệp CSV; $1.849$ đơn hàng có trạng thái cuối khác biệt được tự động chèn thêm một sự kiện `TERMINAL` đặt sau sự kiện muộn nhất của đơn đó đúng $1\text{ giây}$ để ghi đè trạng thái đích mà không cần so sánh thứ hạng. Đồng thời, $229$ sự kiện có mốc thời gian sớm hơn cả thời điểm đặt hàng được kẹp thời điểm phát lại về đúng mốc đặt mua, trong khi giá trị cột ghi vào cơ sở dữ liệu vẫn giữ nguyên theo CSV gốc. Trước khi xuất tệp `events.parquet`, bộ tiền xử lý tự động kiểm tra khẳng định (*self-assert*) bốn bất biến: mỗi đơn có đúng một sự kiện `PURCHASE`, tổng số sự kiện đánh giá khớp CSV, không tồn tại sự kiện nào phát trước mốc đặt mua và trạng thái cuối cùng của toàn bộ $99.441$ đơn khớp $100\%$ với dữ liệu gốc.

Cách xác định thời điểm phát cho sự kiện `TERMINAL` tạo ra một đặc tính vận hành cần lưu ý: do sự kiện muộn nhất của đơn hàng thường là thời điểm khách gửi khảo sát đánh giá, có $1.746$ trên tổng số $1.849$ sự kiện `TERMINAL` nằm sau mốc đánh giá với trung vị khoảng $26\text{ ngày}$ dữ liệu tính từ mốc vòng đời cuối. Vì vậy, trong quá trình phát lại trực tiếp, một đơn hàng bị hủy có thể tạm thời mang trạng thái cũ vài tuần thời gian ảo trước khi nhận sự kiện hủy; trạng thái hội tụ cuối cùng vẫn hoàn toàn chính xác, và hiện tượng trễ này có thể được tinh chỉnh nếu tính mốc `TERMINAL` dựa trên cột mốc vận hành muộn nhất thay vì tính chung cả sự kiện đánh giá.

### 2.4.3 Đồng hồ ảo và cơ chế phát lại [main.tex:L752]
<!-- label: sec:ch2-virtual-clock -->

Bộ mô phỏng phát lại bảng sự kiện theo một đồng hồ ảo vận hành nhanh gấp $k$ lần thời gian thực theo phương trình \eqref{eq:virtual-clock}, trong đó $T_0$ là mốc thời điểm ảo đã phát tới lúc khởi chạy phiên và $t_0$ là thời điểm đồng hồ thực tương ứng:

<!-- equation main.tex:L756-L759 -->
$$
T_{\text{ảo}}(t) = T_0 + k \cdot (t - t_0)
$$
<!-- label: eq:virtual-clock -->

Với hệ số gia tốc mặc định $k = 1.440$, mỗi phút thời gian thực tương ứng trọn vẹn một ngày dữ liệu lịch sử. Toàn bộ sự kiện trước ngày 01/06/2017 ($11.695$ đơn hàng, chiếm khoảng $12\%$ quy mô) được nạp nhanh ở chế độ khởi tạo (`bootstrap`) làm nền dữ liệu lịch sử — mô phỏng một website đã đi vào hoạt động một thời gian trước khi gắn hệ thống phân tích — nhờ đó chu kỳ thu nhận đầu tiên đóng vai trò nạp khởi tạo toàn phần và các chu kỳ tiếp theo vận hành ở chế độ nạp tăng dần. Phần lịch sử còn lại (bao gồm cả đỉnh tải tháng 11/2017) được phát trực tiếp (`live`) trong khoảng $8{,}6\text{ giờ}$ thực tế; mỗi cửa sổ thu nhận $15\text{ phút}$ khi đó bao phủ xấp xỉ $15\text{ ngày}$ dữ liệu nghiệp vụ. Khi cần kiểm thử chịu tải nhanh, hệ số $k$ có thể nâng lên $14.400$ ($1\text{ phút}$ thực bằng $10\text{ ngày}$ dữ liệu).

Theo chu kỳ mỗi giây một lần, bộ mô phỏng truy xuất các sự kiện đã tới hạn theo $T_{\text{ảo}}(t)$ và áp dụng vào MySQL theo từng lô tối đa $5.000$ sự kiện; mỗi lô dữ liệu cùng thao tác cập nhật con trỏ thời điểm ảo trong bảng `sim_state` được gói gọn trong một giao dịch cơ sở dữ liệu duy nhất, đảm bảo dữ liệu nghiệp vụ và vị trí đồng hồ luôn cùng xác nhận thành công hoặc cùng hủy bỏ nguyên tử. Mọi câu lệnh ghi đều có tính lũy đẳng (`INSERT IGNORE` bỏ qua bản ghi đã tồn tại, còn `UPDATE` được bảo vệ bởi quy tắc thứ hạng chỉ tiến). Nhờ đó, sau bất kỳ sự cố dừng đột ngột nào, tiến trình tiếp tục phát từ mốc thời gian đã lưu mà không sinh bản ghi trùng lặp (ngoại trừ một trường hợp biên hiếm gặp nếu tiến trình ngắt đúng vào ranh giới giữa hai lô chia sẻ cùng một mốc thời gian). Khi kích hoạt tiếp tục (`resume`) sau khoảng thời gian tạm dừng (`pause`), đồng hồ ảo tự động neo lại gốc $t_0$ theo giờ thực hiện tại để khoảng thời gian nghỉ không bị phát bù dồn cục thành một đỉnh tải giả tạo.

## 2.5 Thu nhận dữ liệu vào vùng Bronze [main.tex:L765]
<!-- label: sec:ch2-bronze-ingest -->

Tầng thu nhận dữ liệu nguồn gồm ba luồng công việc (*DAG*) chuyên trách của Apache Airflow (Bảng \ref{tab:ch2-ingest-dags}), kết nối vào cơ sở dữ liệu nghiệp vụ qua tài khoản chỉ đọc `etl_ro` và ghi dữ liệu thô định dạng Parquet lên cụm lưu trữ đối tượng MinIO thông qua giao thức chuẩn S3 (trong kiến trúc tích hợp toàn hệ thống, vùng lưu trữ thô trên bucket `olist-lake` được định danh là Vùng tiếp nhận `landing/` và các luồng mang tên tương ứng `ingest_oltp_to_landing`, `reconcile_landing` trước khi đồng bộ sang bảng Iceberg tầng Bronze của cụm kho hồ).

[TABLE | line: main.tex:L770-L786 | type: table | label: tab:ch2-ingest-dags | caption: Cấu trúc ba đồ thị công việc (DAG) của tầng thu nhận dữ liệu từ hệ thống nguồn]

| **Đồ thị công việc (DAG)** | **Lịch chạy** | **Phạm vi bảng** | **Cơ chế vận hành cốt lõi** |
|---|---|---|---|
| `ingest_oltp_to_landing`<br> *(mô hình `ingest_oltp_to_bronze`)* | Mỗi 15 phút | 5 bảng giao dịch | Nạp tăng dần theo cửa sổ dấu mốc `updated_at` |
| `ingest_reference_snapshot` | Hằng ngày | 4 bảng tham chiếu | Chụp nhanh toàn bộ bảng theo ngày lô-gic |
| `reconcile_landing`<br> *(mô hình `reconcile_bronze`)* | Mỗi giờ | 5 bảng giao dịch | Đối chiếu phiên bản nguồn với vùng thu nhận, cảnh báo và xuất lệnh khôi phục khi thiếu |

### 2.5.1 Nạp tăng dần bảng giao dịch [main.tex:L788]

Luồng thu nhận tăng dần gồm bốn tác vụ nối tiếp: xác định cửa sổ dữ liệu (`get_window`), trích xuất và ghi dữ liệu song song (`extract_load`), ghi tệp kê khai tóm tắt (`write_manifest`) và chốt mốc đánh dấu (`commit_watermark`) như minh họa trên Hình \ref{fig:ch2-ingest-dag-steps}. Mỗi bảng giao dịch duy trì một biến dấu mốc (*watermark*) riêng lưu giá trị cận trên của cửa sổ gần nhất đã thu nhận thành công. Ở mỗi lượt chạy, hệ thống chỉ đọc các dòng có `updated_at` thuộc nửa khoảng (`wm_from`, `wm_to`], trong đó `wm_from` là watermark hiện hành và `wm_to` là thời gian thực lấy trực tiếp từ đồng hồ của MySQL trừ lùi $10\text{ giây}$. Việc lấy mốc giờ từ chính máy chủ cơ sở dữ liệu giúp triệt tiêu sai lệch đồng hồ với máy chạy Airflow, còn khoảng đệm trễ $10\text{ giây}$ chừa biên an toàn cho các giao dịch đang thực thi chưa kịp xác nhận (*commit*) — vốn chỉ kéo dài dưới một giây trên bộ mô phỏng.

[FIGURE | line: main.tex:L792-L797 | label: fig:ch2-ingest-dag-steps | file: assets/ch2-ingest-dag-steps.pdf | caption: Chuỗi bốn bước tác vụ và cơ chế bảo toàn dấu mốc watermark khi gặp lỗi của luồng thu nhận gia tăng]

Dữ liệu kết quả được đọc phân luồng theo từng khối và ghi thành các mảnh tệp cột Parquet kích thước tối đa $100.000$ dòng, thực thi ánh xạ động song song cho cả năm bảng giao dịch. Biến watermark chỉ được phép cập nhật sau khi toàn bộ dữ liệu của cả năm bảng cùng tệp kê khai `manifest.json` đã ghi hoàn tất; nếu xảy ra lỗi ở bất kỳ bước trung gian nào, watermark được giữ nguyên trạng để lượt thực thi kế tiếp tự động quét lại đúng cửa sổ cũ. Thiết kế này bảo đảm mỗi phiên bản bản ghi được đưa lên vùng thu nhận ít nhất một lần (*At-Least-Once*), còn các phiên bản trùng lặp (nếu phát sinh do thử lại) sẽ được loại bỏ tất định ở bước làm sạch phía sau. Đường dẫn thư mục của mỗi lô dữ liệu được định danh theo mốc đầu cửa sổ `wm_from`, nhờ đó việc chạy lại cùng một cửa sổ chỉ ghi đè sạch lên tệp của chính nó, trong khi hai cửa sổ kế tiếp nhau không bao giờ ghi đè vào chung một vị trí. Đồng thời, đồ thị công việc giới hạn tối đa một phiên chạy tích cực tại mỗi thời điểm nhằm ngăn hai tiến trình đọc chồng lấn và tranh chấp chốt cùng một watermark.

Phương pháp thu nhận dựa trên cột `updated_at` có hai giới hạn đặc thù: không tự phát hiện được thao tác xóa vật lý (`DELETE`) và chỉ ghi nhận trạng thái sau cùng của một bản ghi nếu bản ghi đó chuyển đổi nhiều bước ngay giữa hai chu kỳ quét liên tiếp. Với tốc độ $k = 1.440$, mỗi cửa sổ $15\text{ phút}$ tương ứng khoảng $15\text{ ngày}$ dữ liệu lịch sử nên khoảng một phần ba tổng số đơn hàng hoàn tất vòng đời trong cùng một cửa sổ và chỉ xuất hiện ở một phiên bản duy nhất. Hai giới hạn này hoàn toàn phù hợp trong phạm vi bài toán phân tích lịch sử đơn hàng và có thể được giải quyết triệt để khi chuyển sang thu thập từ nhật ký nhị phân CDC đã bật sẵn.

### 2.5.2 Bảng tham chiếu và tổ chức vùng Bronze [main.tex:L803]
<!-- label: sec:ch2-ref-snapshot -->

Đồ thị `ingest_reference_snapshot` thực hiện chụp toàn bộ bốn bảng tham chiếu mỗi ngày một lần vào phân vùng thư mục mang nhãn ngày chụp. Do các bảng danh mục này không có cột `updated_at` và tần suất biến động thấp, chụp toàn phần là chiến lược đơn giản và tin cậy nhất; chuỗi ảnh chụp theo ngày còn giúp lưu giữ lịch sử phục vụ truy vết các chiều dữ liệu thay đổi chậm. Đổi lại, bảng tọa độ địa lý quy mô khoảng $1\text{ triệu}$ dòng phải sao chép lại mỗi ngày — mức chi phí lưu trữ hoàn toàn chấp nhận được ở quy mô của đề tài.

Dữ liệu thu nhận được lưu theo nguyên tắc chỉ ghi nối thêm (*append-only*) và giữ lại trọn vẹn mọi phiên bản dòng từng đi qua hệ thống để sẵn sàng tái xử lý từ đầu khi quy tắc nghiệp vụ của các tầng sau thay đổi. Mỗi bản ghi được đính kèm các cột siêu dữ liệu ghi nhận thời điểm thu nhận, tên bảng nguồn và mã lô nạp nhằm bảo đảm khả năng truy nguyên nguồn gốc; đặc biệt mọi mảnh tệp Parquet của cùng một bảng đều bị cưỡng chế tuân theo một khung lược đồ cột cố định suy xuất từ bảng nguồn để động cơ Apache Spark có thể đọc gộp toàn bộ các lô lịch sử cùng lúc mà không gặp xung đột kiểu dữ liệu. Quy trình tích hợp tiếp theo từ vùng tiếp nhận này vào các bảng mở Apache Iceberg của kho hồ dữ liệu được trình bày chi tiết tại Chương 4.

### 2.5.3 Kiểm tra tính đầy đủ [main.tex:L810]

Khoảng lùi an toàn $10\text{ giây}$ chỉ giúp giảm thiểu xác suất chứ không loại bỏ tuyệt đối nguy cơ bỏ sót dữ liệu về mặt lý thuyết. Do giá trị `updated_at` được MySQL gán tại thời điểm câu lệnh thực thi chứ không phải thời điểm giao dịch hoàn tất xác nhận, một giao dịch bị treo quá lâu trước khi `COMMIT` có thể khiến bản ghi của nó mang dấu thời gian lùi về phía sau cửa sổ đã đọc và bị bỏ qua vĩnh viễn mà không phát sinh bất kỳ ngoại lệ kết nối nào.

Đồ thị đối soát hàng giờ (`reconcile_landing`) được thiết kế chuyên biệt để phát hiện kịch bản rò rỉ này. Mỗi giờ một lần, luồng đối soát trích xuất toàn bộ cặp khóa chính và dấu thời gian `updated_at` nằm dưới mốc watermark đã chốt trong cơ sở dữ liệu nguồn để so khớp tập hợp ở độ chính xác mili-giây với toàn bộ các mảnh Parquet hiện có trên lưu trữ đối tượng. Ngay khi phát hiện bất kỳ phiên bản nào vắng mặt, tác vụ lập tức chuyển trạng thái thất bại kèm danh sách các khóa mẫu bị thiếu và câu lệnh đặt lùi watermark chính xác để chu kỳ thu nhận kế tiếp tự động quét bù đoạn dữ liệu bị khuyết. Phép kiểm tra toàn cục này được tách thành một đồ thị độc lập chạy theo chu kỳ thưa hơn (hàng giờ thay vì 15 phút) do chi phí đọc quét danh mục tệp tăng dần theo thời gian tích lũy lịch sử.

## 2.6 Kiểm chứng [main.tex:L816]
<!-- label: sec:ch2-verification -->

Độ chính xác của hệ thống nguồn giả lập được kiểm chứng bằng cách phát lại tốc độ cao toàn bộ phần lịch sử còn lại ($434.131$ sự kiện hoàn tất trong khoảng $68\text{ giây}$) rồi thực thi công cụ đối soát tự động (`verify_source.py`) so sánh trực tiếp cơ sở dữ liệu nghiệp vụ MySQL với 9 tệp CSV gốc (trả mã thoát lỗi khác không nếu bất kỳ tiêu chí nào lệch chuẩn). Kết quả thực nghiệm xác nhận mọi tiêu chí kiểm tra về số dòng, phân bố trạng thái đơn, năm cột mốc thời gian (kể cả số lượng giá trị khuyết), điểm đánh giá và tổng giá trị tiền tệ đều khớp tuyệt đối $100\%$, chứng minh các quy tắc xử lý bất thường ở Mục \ref{sec:ch2-anomaly-handling} hoàn toàn không làm biến dạng trạng thái hội tụ cuối cùng của dữ liệu.

Tầng thu nhận dữ liệu được kiểm chứng thực nghiệm qua hai kịch bản vận hành:
1. **Kịch bản thu nhận nền khởi tạo:** Ngay ở lượt thu nhận đầu tiên sau bước `bootstrap`, số lượng bản ghi thu nhận trên lưu trữ đối tượng khớp chính xác tuyệt đối với cơ sở dữ liệu nguồn ở cả năm bảng giao dịch.
2. **Kịch bản thu nhận xen kẽ chịu tải động:** Bộ mô phỏng được cho phát trực tiếp ở tốc độ cao $k = 14.400$ từ mốc 01/06/2017 tới khoảng 19/06/2017, đồng thời kích hoạt ba lượt thu nhận thủ công gối chồng lên lượt thu nhận tự động theo lịch. Vùng lưu trữ khi đó ghi nhận tổng cộng $15.715$ bản ghi phiên bản cho $13.773$ đơn hàng phân biệt; sau khi áp dụng phép khử trùng giữ phiên bản mới nhất theo khóa, tập kết quả hội tụ về đúng $13.773$ đơn hàng với trạng thái khớp $100\%$ so với cơ sở dữ liệu nguồn tại mốc dừng, trong khi $1.942$ bản ghi phiên bản dôi ra xác nhận tầng thu nhận đã nắm bắt trung thực các bước chuyển đổi trạng thái trung gian. Đáng chú ý, chính kịch bản kiểm thử chịu tải chồng lấn này đã giúp phát hiện sớm lỗi thiết kế ở phiên bản đầu tiên của DAG — khi đường dẫn thư mục đặt theo mốc lịch chạy khiến lượt chạy thủ công và tự động ghi đè mất dữ liệu của nhau — từ đó dẫn tới giải pháp định danh phân vùng theo mốc đầu cửa sổ `wm_from` đang vận hành ổn định hiện nay.

Các kịch bản kiểm thử ban đầu nêu trên được hoàn thiện nối tiếp bằng cơ chế đối soát tự động hàng giờ (`reconcile_landing`) xuyên suốt toàn bộ lịch sử $99.441$ đơn hàng; những đánh đổi kỹ thuật của phương pháp dấu thời gian cập nhật sẽ tiếp tục được đặt trong bức tranh đánh giá tổng thể toàn hệ thống tại Chương 6.

# Chương 3. Quản trị dữ liệu và thiết kế kho dữ liệu [main.tex:L834]
<!-- label: chap:data-governance-warehouse -->

## 3.1 Quản trị dữ liệu [main.tex:L837]
<!-- label: sec:ch3-data-governance -->

Khung quản trị dữ liệu của nền tảng được thiết lập xuyên suốt từ vùng tiếp nhận đến tầng phục vụ phân tích nhằm bảo đảm ba trụ cột: an toàn kiểm soát truy cập, khả năng đối soát truy vết và chất lượng dữ liệu đầu ra.

- **Kiểm soát truy cập:** Hệ thống phân tách rõ ràng quyền hạn giữa cụm dữ liệu nguồn và cụm xử lý Lakehouse. Cụ thể, tài khoản kết nối chuyên biệt từ cụm xử lý sang kho lưu trữ đối tượng nguồn chỉ được cấp các quyền đọc tối thiểu (kiểm tra vùng lưu trữ, liệt kê danh mục và đọc tệp trong vùng tiếp nhận của dự án), ngăn chặn tuyệt đối mọi thao tác ghi đè hoặc xóa nhầm dữ liệu nguyên bản.

- **Đối soát và truy xuất nguồn gốc:**
  - Tại tầng Bronze, toàn bộ dữ liệu gốc được lưu giữ nguyên trạng dưới dạng văn bản thuần túy theo cơ chế chỉ nối thêm và tự động đính kèm năm trường siêu dữ liệu đối soát gồm: thời điểm cập nhật từ nguồn, thời điểm nạp vào hệ thống, đường dẫn tệp nguồn, mã định danh mẻ chạy và dấu thời gian sửa đổi của tệp.
  - Việc sử dụng định dạng bảng mở Apache Iceberg v2 kết hợp cùng hệ thống danh mục quản lý lưu trữ trên PostgreSQL giúp bảo đảm tính toàn vẹn giao dịch ACID, cô lập các phiên bản ảnh chụp nhanh và hỗ trợ khôi phục dữ liệu về bất kỳ thời điểm nào trong quá khứ.

- **Kiểm soát chất lượng dữ liệu và cách ly bản ghi lỗi:** Các bản ghi không đạt chuẩn tại tầng Silver không bị loại bỏ âm thầm mà được chuyển hướng sang bảng cách ly kèm theo danh sách mã lỗi vi phạm, lý do từ chối và toàn bộ dữ liệu gốc dưới dạng chuỗi JSON để phục vụ kiểm tra. Tầng Silver và Gold vận hành theo cơ chế tái tạo toàn phần (ghi đè toàn bộ bảng từ dữ liệu Bronze) nhằm bảo đảm tính lũy đẳng tuyệt đối. Hệ thống không tự động sửa đổi hay nạp ngược từ bảng cách ly; thay vào đó, khi dữ liệu sai lệch được khắc phục tại hệ thống nguồn và đồng bộ lại, chu kỳ xử lý kế tiếp của tầng Silver sẽ tự động chọn phiên bản mới nhất hợp lệ và ghi đè lại phân vùng cách ly tương ứng, giúp bản ghi tự động được phục hồi vào kho dữ liệu mà không phát sinh trùng lặp. Các nhóm quy tắc kiểm định bao gồm:
  1. *Chuẩn hóa định dạng và địa danh:* Tự động chuyển đổi các chuỗi ký tự rỗng hoặc khoảng trắng thừa về giá trị rỗng chuẩn, khử dấu tiếng Bồ Đào Nha cho tên thành phố nhằm đồng nhất địa danh, đồng thời lọc ký tự số và chuẩn hóa mã bưu chính 5 chữ số trước khi chuyển về kiểu số nguyên để đồng nhất khóa nối địa lý giữa các bảng.
  2. *Kiểm tra khóa chính, mã vùng và dấu thời gian:* Cách ly các bản ghi bị khuyết thiếu khóa định danh chính, mã bưu chính rỗng hoặc sai định dạng số trên bảng tọa độ, cũng như thiếu thời điểm khởi tạo đơn mua hàng.
  3. *Kiểm tra dòng thời gian đơn hàng (quy tắc A1–A6):* Một đơn hàng hợp lệ phải tuân thủ trình tự thời gian tuyến tính qua bốn cột mốc: đặt mua $\rightarrow$ duyệt đơn $\rightarrow$ bàn giao vận chuyển $\rightarrow$ giao tới khách hàng. Hệ thống đối chiếu chéo sáu cặp điều kiện vi phạm đảo ngược thời gian (chỉ đánh giá khi cả hai mốc đều có giá trị, bỏ qua các mốc khuyết do đơn chưa hoàn tất):
     - **A1:** Thời điểm duyệt đơn sớm hơn thời điểm đặt mua.
     - **A2:** Thời điểm bàn giao cho đơn vị vận chuyển sớm hơn thời điểm đặt mua.
     - **A3:** Thời điểm bàn giao cho đơn vị vận chuyển sớm hơn thời điểm duyệt đơn.
     - **A4:** Thời điểm giao tới khách hàng sớm hơn thời điểm bàn giao cho đơn vị vận chuyển.
     - **A5:** Thời điểm giao tới khách hàng sớm hơn thời điểm đặt mua.
     - **A6:** Thời điểm giao tới khách hàng sớm hơn thời điểm duyệt đơn.

     Bất kỳ đơn hàng nào vi phạm ít nhất một quy tắc đều bị tách sang bảng cách ly cùng tổ hợp mã lỗi tương ứng, qua đó giữ lại phần lớn đơn hàng hợp lệ trên tổng số đơn gốc.
  4. *Toàn vẹn tham chiếu và cách ly dây chuyền:* Kiểm tra liên kết khóa ngoại giữa các bảng sự kiện và danh mục để cách ly các bản ghi mồ côi. Khi một đơn hàng bị loại khỏi bảng đơn hàng chuẩn do vi phạm quy tắc chất lượng, toàn bộ các dòng mặt hàng, thanh toán và đánh giá thuộc về đơn hàng đó ở bước sau cũng tự động bị chặn và chuyển vào bảng cách ly nhằm bảo toàn tính nhất quán tuyệt đối.

## 3.2 Thiết kế kho dữ liệu [main.tex:L869]
<!-- label: sec:ch3-warehouse-design -->

Mô hình dữ liệu của kho hồ được tổ chức theo kiến trúc phân tầng Medallion ba lớp (Bronze – Silver – Gold), chuyển dịch dần từ dữ liệu thô nguyên bản sang mô hình thực thể chuẩn hóa và cuối cùng là các lược đồ phân tích đa chiều chuyên biệt.

### 3.2.1 Tầng Bronze: Dữ liệu thô nguyên bản [main.tex:L874]
<!-- label: subsec:ch3-bronze -->

Tầng Bronze đóng vai trò lớp lưu trữ lịch sử thô của kho hồ dữ liệu. Toàn bộ thuộc tính nghiệp vụ được lưu dưới kiểu chuỗi ký tự để tránh xung đột kiểu dữ liệu khi hệ thống nguồn thay đổi. Tầng này gồm chín bảng tương ứng trực tiếp với hệ thống nguồn: bảng đơn hàng (`olist_orders`), chi tiết sản phẩm trong đơn (`olist_order_items`), giao dịch thanh toán (`olist_order_payments`), đánh giá của khách hàng (`olist_order_reviews`), khách hàng (`olist_customers`), sản phẩm (`olist_products`), nhà bán hàng (`olist_sellers`), tọa độ địa lý (`olist_geolocation`) và bảng dịch tên ngành hàng (`product_category_name_translation`).

### 3.2.2 Tầng Silver: Mô hình thực thể chuẩn hóa 3NF [main.tex:L879]
<!-- label: subsec:ch3-silver -->

Tầng Silver là lớp dữ liệu sạch, chuẩn hóa kiểu dữ liệu và được mô hình hóa theo lược đồ thực thể đạt dạng chuẩn thứ ba (3NF) sử dụng khóa tự nhiên. Việc duy trì chuẩn 3NF tại tầng trung gian giúp loại bỏ dư thừa dữ liệu và tạo nguồn chân lý duy nhất cho mọi bài toán khai thác phía sau. Tầng này chia thành hai nhóm thực thể:

- **Nhóm thực thể danh mục:** Bao gồm năm bảng thực thể chuẩn hóa:
  - `geolocation`: Khử trùng lặp và tính tọa độ trọng tâm trung bình theo từng tiền tố mã bưu chính.
  - `categories`: Bổ sung đầy đủ bản dịch tiếng Anh cho các danh mục còn thiếu trong dữ liệu gốc (nhóm trò chơi máy tính và thiết bị nhà bếp), đồng thời gán nhãn mặc định cho các sản phẩm khuyết danh mục.
  - `customers`: Hợp nhất toàn bộ các mã giao dịch đơn lẻ về định danh cá nhân duy nhất của khách hàng thông qua việc chọn phiên bản bản ghi mới nhất và ưu tiên thứ tự từ điển tất định.
  - `sellers` và `products`: Chuẩn hóa thông tin địa lý nhà bán hàng cùng các thuộc tính kích thước, khối lượng và danh mục của sản phẩm.

- **Nhóm thực thể giao dịch:** Bao gồm bốn bảng giao dịch đã qua kiểm định chất lượng: bảng đơn hàng hợp lệ (`orders`), chi tiết mặt hàng bán ra (`order_items`), giao dịch thanh toán (`order_payments`) và phản hồi đánh giá đã khử trùng lặp (`order_reviews`).

### 3.2.3 Tầng Gold: Mô hình hóa đa chiều theo tác nhân phân tích [main.tex:L895]
<!-- label: subsec:ch3-gold -->

Tầng Gold chuyển đổi dữ liệu chuẩn hóa 3NF từ tầng Silver thành các lược đồ đa chiều phục vụ trực tiếp hai nhóm người dùng mục tiêu đã xác định ở Chương 1, sau đó đồng bộ sang hệ quản trị phân tích ClickHouse để phục vụ khai thác trực quan.

#### 3.2.3.1 Phân hệ thị trường [main.tex:L900]

Phân hệ thị trường phục vụ Ban giám đốc được thiết kế theo lược đồ hình sao chuẩn của Kimball, sử dụng khóa thay thế tạo từ thuật toán băm tất định 64-bit và phân vùng vật lý các bảng sự kiện theo tháng đặt hàng. Danh sách tám bảng vật lý cốt lõi được trình bày chi tiết tại Bảng \ref{tab:ch3-gold-market-tables}. Ngoài ra, trên cơ sở dữ liệu phục vụ phân tích của ClickHouse, hệ thống xây dựng bổ sung chín khung nhìn nghiệp vụ (`order_summary`, `item_sales`, `item_flow`, `geo_customer`, `geo_seller`, `customer_rfm`, `first_order_repurchase`, `cust_2nd_gap` và `v_dim_seller`) nhằm chuẩn hóa ngữ nghĩa các phép nối và đóng gói quy tắc lọc cho Power BI.

[TABLE | line: main.tex:L904-L930 | type: table | label: tab:ch3-gold-market-tables | caption: Danh sách tám bảng vật lý chính tại phân hệ thị trường của tầng Gold và ClickHouse]

| **Tên bảng** | **Mô tả nghiệp vụ** |
|---|---|
| `fact_order_summary` | Tổng hợp thông tin đơn hàng, tổng giá trị giao dịch, thời gian giao nhận và điểm đánh giá. |
| `fact_item_sales` | Chi tiết từng sản phẩm bán ra phân rã theo đơn hàng, ngành hàng và nhà bán hàng. |
| `dim_customer_profile` | Hồ sơ khách hàng kèm phân khúc hành vi mua sắm và tỷ lệ quay lại trong 90 ngày. |
| `dim_seller` | Thông tin nhà bán hàng, thứ hạng doanh số, tỷ lệ giao hàng trễ hạn và tỷ lệ đánh giá tiêu cực. |
| `dim_category` | Danh mục sản phẩm và phân nhóm theo ma trận tăng trưởng kinh doanh. |
| `dim_date` | Bảng chiều thời gian chuẩn hóa phục vụ phân tích xu hướng theo ngày, tháng và năm. |
| `dim_state` | Thông tin các bang, vùng địa lý và quy mô dân số tại Brazil. |
| `report_period` | Tham số kỳ báo cáo hiện hành và các ngưỡng trung vị phục vụ đối chiếu trên biểu đồ ma trận. |

#### 3.2.3.2 Phân hệ người bán [main.tex:L932]

Phân hệ người bán gồm 27 bảng dữ liệu được tính toán sẵn theo các lát cắt thời gian (ngày, tháng, khung giờ, thứ trong tuần), tổ chức thành năm nhóm nghiệp vụ nhằm phục vụ ứng dụng giám sát vận hành của từng gian hàng (Bảng \ref{tab:ch3-gold-seller-tables}).

[TABLE | line: main.tex:L938-L1004 | type: longtable | label: tab:ch3-gold-seller-tables | caption: Danh sách đầy đủ 27 bảng tại phân hệ người bán]

| **Nhóm nghiệp vụ** | **Tên bảng** | **Hạt dữ liệu và vai trò phân tích** |
|---|---|---|
| Nền tảng và chi tiết <br> (6 bảng) | `sales_detail` | Từng dòng sản phẩm bán ra; làm phẳng thông tin đơn, hàng hóa, địa lý và đánh giá phục vụ tra cứu chi tiết. |
|  | `orders` | Từng đơn hàng toàn sàn; tổng hợp trạng thái, mốc giao vận, giá trị thanh toán và điểm đánh giá. |
|  | `payments_by_order` | Từng đơn hàng; gom nhóm tổng tiền thanh toán, số lượt và số phương thức thanh toán của đơn. |
|  | `reviews` | Từng đơn hàng; trích xuất đánh giá mới nhất của mỗi đơn để loại bỏ trùng lặp đánh giá. |
|  | `seller_order` | Người bán + Đơn hàng; tách bạch doanh thu, số lượng hàng và tiến độ giao vận thuộc riêng từng gian hàng trong đơn đa shop. |
|  | `customer_order_bridge` | Người bán + Khách hàng + Đơn hàng; bảng cầu nối truy vết lịch sử giao dịch của từng khách tại mỗi shop. |
| Doanh số, ngành hàng và địa lý <br> (7 bảng) | `sales_performance_daily` | Người bán + Ngày mua; theo dõi số đơn, sản lượng, doanh thu thuần và cước vận chuyển hằng ngày. |
|  | `sales_performance_monthly` | Người bán + Tháng; tổng hợp doanh thu, cước phí và đơn giá bán trung bình theo tháng. |
|  | `category_performance_daily` | Người bán + Ngày mua + Ngành hàng; đo lường doanh số và sản lượng từng danh mục theo ngày. |
|  | `category_performance_monthly` | Người bán + Tháng + Ngành hàng; xác định danh mục chủ lực và tính mùa vụ theo tháng. |
|  | `product_performance_monthly` | Người bán + Tháng + Sản phẩm; đánh giá hiệu suất từng mã hàng theo tháng (không mở rộng theo ngày để tối ưu dung lượng). |
|  | `geography_performance_daily` | Người bán + Ngày mua + Bang khách; theo dõi phân bổ đơn hàng và doanh thu theo địa bàn mỗi ngày. |
|  | `geography_performance_monthly` | Người bán + Tháng + Bang khách; phục vụ bản đồ phân bổ sức mua và độ phủ khách hàng theo bang qua các tháng. |
| Đơn hàng và vận hành <br> (7 bảng) | `order_status_daily` | Người bán + Ngày mua + Trạng thái; thống kê cơ cấu đơn theo từng trạng thái xử lý trong ngày. |
|  | `order_status_monthly` | Người bán + Tháng + Trạng thái; giám sát tỷ lệ hoàn tất đơn và tỷ lệ hủy đơn hằng tháng. |
|  | `delivery_performance_daily` | Người bán + Ngày mua; lưu tổng và mẫu số ngày giao, ngày trễ và tỷ lệ trễ hạn hằng ngày để tính trung bình có trọng số. |
|  | `delivery_performance_monthly` | Người bán + Tháng; đánh giá chỉ số thời gian giao hàng và tỷ lệ giao trễ của gian hàng theo tháng. |
|  | `order_hourly_daily` | Người bán + Ngày mua + Giờ đặt; ghi nhận lưu lượng đơn hàng theo 24 khung giờ trong từng ngày. |
|  | `order_hourly_monthly` | Người bán + Tháng + Giờ đặt; xác định khung giờ cao điểm đặt hàng trong tháng của gian hàng. |
|  | `order_weekday_monthly` | Người bán + Tháng + Thứ trong tuần; phân tích xu hướng mua sắm giữa ngày làm việc và cuối tuần. |
| Đánh giá khách hàng <br> (4 bảng) | `review_score_daily` | Người bán + Ngày mua + Điểm sao; theo dõi phân phối điểm đánh giá từ 1 đến 5 sao hằng ngày. |
|  | `review_score_monthly` | Người bán + Tháng + Điểm sao; đo lường mức độ hài lòng và tỷ lệ phản hồi tiêu cực theo tháng. |
|  | `review_geography_monthly` | Người bán + Tháng + Bang + Điểm sao; phát hiện khu vực địa lý có điểm đánh giá thấp do giao vận xa. |
|  | `review_category_monthly` | Người bán + Tháng + Ngành hàng + Điểm sao; giám sát chất lượng trải nghiệm theo từng nhóm sản phẩm. |
| Hành vi khách hàng <br> (3 bảng) | `customer_lifetime` | Người bán + Khách hàng; tổng hợp toàn bộ lịch sử mua, tổng chi tiêu và ngày mua đầu/cuối của từng khách tại shop. |
|  | `customer_activity_monthly` | Người bán + Tháng + Khách hàng; theo dõi tần suất mua và doanh thu đóng góp của từng khách trong tháng. |
|  | `customer_activity_daily` | Người bán + Ngày mua + Khách hàng; ghi nhận chi tiết giao dịch và hành vi đặt nhiều đơn trong ngày. |

# Chương 4. Kiến trúc Lakehouse và quy trình xử lý ELT [main.tex:L1009]
<!-- label: chap:lakehouse-elt -->

## 4.1 Kiến trúc hạ tầng hệ thống Lakehouse [main.tex:L1012]
<!-- label: sec:ch4-lakehouse-arch -->

[FIGURE | line: main.tex:L1015-L1020 | label: fig:ch4-lakehouse-pipeline | file: assets/pipeline.jpg | caption: Kiến trúc hạ tầng hệ thống Lakehouse và luồng dữ liệu phân tầng]

Cụm xử lý và lưu trữ trung tâm được thiết kế theo mô hình kho hồ dữ liệu hiện đại, vận hành dựa trên nguyên lý cốt lõi là **tách biệt hoàn toàn lớp lưu trữ và lớp tính toán**. Thay vì gắn chặt dữ liệu vật lý vào một hệ quản trị cơ sở dữ liệu đơn khối truyền thống, toàn bộ các thành phần được đóng gói thành các dịch vụ độc lập trên Docker Compose và liên kết với nhau qua các giao thức chuẩn mở. Kiến trúc này cho phép mở rộng linh hoạt năng lực tính toán mà không làm ảnh hưởng đến dữ liệu lưu trữ, đồng thời cho phép nhiều công cụ truy vấn khác nhau cùng khai thác chung một nguồn dữ liệu duy nhất mà không cần sao chép hay nhân bản.

Hệ thống Lakehouse được cấu thành từ năm thành phần chức năng chuyên biệt phối hợp khép kín:

- **Lớp lưu trữ đối tượng phân tán (MinIO Lakehouse):** Đóng vai trò là hạ tầng lưu trữ vật lý duy nhất của toàn bộ kho hồ dữ liệu. Dịch vụ khởi tạo tự động thiết lập vùng lưu trữ trung tâm được phân chia rạch ròi theo từng không gian lưu trữ riêng biệt (dữ liệu thô, dữ liệu chuẩn hóa, dữ liệu cách ly lỗi, dữ liệu phân tích thị trường, dữ liệu phân tích người bán) cùng thư mục xuất bản trung gian. Việc lựa chọn lưu trữ đối tượng tương thích chuẩn S3 mang lại khả năng mở rộng dung lượng linh hoạt với chi phí tối ưu, đồng thời cho phép nhiều cụm tính toán truy cập song song dữ liệu từ xa qua mạng với thông lượng cao.

- **Tầng quản lý siêu dữ liệu và định dạng bảng mở (Iceberg REST Catalog và PostgreSQL):** Đây là thành phần giữ vai trò điều phối trung tâm giúp biến các tệp Parquet tĩnh trên MinIO thành các bảng dữ liệu có cấu trúc hoàn chỉnh. Hệ thống sử dụng định dạng bảng mở **Apache Iceberg v2** kết hợp dịch vụ danh mục **Iceberg REST Catalog** (lưu trữ trạng thái trên cơ sở dữ liệu quan hệ **PostgreSQL**). Cơ chế này quản lý chặt chẽ lược đồ cột, cấu trúc phân vùng ẩn và danh sách các ảnh chụp nhanh, qua đó bảo đảm tính toàn vẹn giao dịch ACID, ngăn chặn xung đột đọc – ghi đồng thời giữa Spark và Trino, đồng thời cho phép tiến hóa lược đồ linh hoạt mà không phải viết lại dữ liệu cũ.

- **Động cơ tính toán và biến đổi phân tán (Apache Spark):** Đảm nhiệm toàn bộ khối lượng tính toán nặng của đường ống dữ liệu theo lô thông qua kiến trúc cụm gồm một nút điều phối và các nút thực thi chạy mã nguồn PySpark. Động cơ này kết nối trực tiếp vào vùng tiếp nhận nguồn thông qua cơ chế định tuyến riêng theo vùng lưu trữ để đọc dữ liệu thô, thực thi các phép làm sạch, kiểm định chất lượng, chuẩn hóa mô hình thực thể và tổng hợp chỉ số đa chiều, sau đó ghi kết quả nguyên tử trở lại các bảng Iceberg trên MinIO.

- **Động cơ truy vấn tương tác phân tán (Trino Query Engine):** Đóng vai trò cổng giao tiếp SQL tốc độ cao phục vụ công tác phân tích khám phá dữ liệu và kiểm tra đối soát kỹ thuật. Thông qua việc kết nối trực tiếp với danh mục Iceberg, Trino cho phép kỹ sư và chuyên viên phân tích viết các câu lệnh SQL tiêu chuẩn (qua môi trường Jupyter Notebook hoặc trình khách cơ sở dữ liệu) để truy vấn dữ liệu xuyên suốt từ tầng thô, tầng chuẩn hóa, tầng tổng hợp cho tới bảng cách ly lỗi, đồng thời hỗ trợ lưu trữ các bảng phân tích trung gian ngay tại chỗ trên MinIO mà không cần di chuyển hay sao chép dữ liệu.

- **Hệ quản trị phân tích trực tuyến độ trễ thấp (ClickHouse):** Đóng vai trò là tầng phục vụ chuyên biệt hướng tới người dùng cuối. Mặc dù Trino và Iceberg rất mạnh trong xử lý và truy vấn dữ liệu lớn, các công cụ trực quan hóa như Power BI Desktop và ứng dụng Streamlit đòi hỏi tốc độ phản hồi dưới một giây cho hàng loạt truy vấn tương tác đồng thời khi người dùng thao tác lọc đa chiều. Do đó, các bảng tổng hợp ở tầng Gold được đồng bộ sang cơ sở dữ liệu hướng cột hiệu năng cao ClickHouse (tách riêng hai cơ sở dữ liệu phục vụ thị trường và người bán), tận dụng khả năng nén dữ liệu vượt trội và thực thi vector hóa để tối ưu hóa tuyệt đối trải nghiệm phân tích trực quan.

[TABLE | line: main.tex:L1038-L1060 | type: table | label: tab:ch4-infra-components | caption: Các thành phần dịch vụ trong cụm Lakehouse]

| **Thành phần dịch vụ** | **Vai trò cốt lõi trong kiến trúc Lakehouse** |
|---|---|
| MinIO Lakehouse | Lớp lưu trữ đối tượng vật lý chứa các tệp Parquet của bảng Iceberg và vùng xuất bản. |
| PostgreSQL Catalog | Cơ sở dữ liệu lưu trữ danh mục bảng, lược đồ và con trỏ phiên bản snapshot. |
| Iceberg REST Catalog | Dịch vụ giao diện lập trình điều phối giao dịch ACID và siêu dữ liệu bảng Iceberg. |
| Apache Spark | Cụm tính toán phân tán thực thi quy trình biến đổi dữ liệu Medallion. |
| Trino Query Engine | Động cơ truy vấn SQL phân tán phục vụ phân tích khám phá và đối soát đa tầng. |
| ClickHouse | Hệ quản trị phân tích hướng cột hiệu năng cao phục vụ trực tiếp Power BI và Streamlit. |

## 4.2 Quy trình vận hành và tự động hóa ELT [main.tex:L1062]
<!-- label: sec:ch4-elt-pipeline -->

Toàn bộ quy trình xử lý dữ liệu từ khâu tiếp nhận nguồn tới tầng phục vụ phân tích được đóng gói thành đường ống tự động hóa nhất quán, có thể kích hoạt toàn trình hoặc lập lịch định kỳ hằng giờ trên hệ thống điều phối Apache Airflow. Để tránh xung đột thời điểm ghi dữ liệu với luồng thu thập nguồn (vốn chạy mỗi 15 phút), luồng xử lý Lakehouse được lập lịch kích hoạt lệch pha vào phút thứ 5 của mỗi giờ, tích hợp cơ chế kiểm tra ngắt mạch đối chiếu mã lô trên tệp kê khai mới nhất với trạng thái đã xử lý nhằm bỏ qua chu kỳ rỗng khi không có dữ liệu mới, đồng thời sử dụng hàng đợi tài nguyên đơn luồng để các tác vụ tính toán thực thi tuần tự an toàn trong giới hạn bộ nhớ của nút xử lý. Luồng dữ liệu vận hành khép kín qua bốn giai đoạn nối tiếp:

1. **Giai đoạn 1 – Khởi tạo hạ tầng và định nghĩa lược đồ bảng:**
   Hệ thống khởi chạy toàn bộ các dịch vụ trong cụm Lakehouse, bảo đảm danh mục PostgreSQL, dịch vụ Iceberg REST, lưu trữ MinIO và cụm Spark sẵn sàng tiếp nhận tác vụ. Tiếp đó, bộ điều phối trung tâm kích hoạt bước khởi tạo định nghĩa dữ liệu trên Spark để tự động tạo lập năm phân vùng lưu trữ (dữ liệu thô, dữ liệu chuẩn hóa, dữ liệu cách ly lỗi, dữ liệu thị trường và dữ liệu người bán) cùng cấu trúc bảng Iceberg tương ứng một cách lũy đẳng, bảo đảm an toàn tuyệt đối khi chạy lại nhiều lần.

2. **Giai đoạn 2 – Nạp dữ liệu thô vào tầng Bronze:**
   Cụm tính toán Spark thực thi giai đoạn nạp thô thông qua việc kết nối trực tiếp tới vùng tiếp nhận nguồn bằng cơ chế định tuyến riêng theo vùng lưu trữ và tài khoản chỉ đọc. Quá trình nạp vận hành ở chế độ chỉ nối thêm, sử dụng cơ chế kiểm tra đường dẫn và dấu thời gian sửa đổi của tệp nguồn để ngăn chặn nạp trùng lặp các lô dữ liệu cũ, chuẩn hóa chuỗi rỗng thành giá trị khuyết chuẩn, giữ nguyên kiểu chuỗi ký tự và gắn đầy đủ năm trường siêu dữ liệu đối soát trước khi ghi nhận ảnh chụp nhanh đầu tiên vào tầng Bronze.

3. **Giai đoạn 3 – Làm sạch, chuẩn hóa tầng Silver và cách ly dữ liệu lỗi:**
   Spark tiếp tục điều phối hai giai đoạn xử lý kế tiếp trên tập dữ liệu thô vừa nạp:
   - *Chuẩn hóa thực thể danh mục:* Dùng hàm cửa sổ phân vùng theo khóa tự nhiên để chọn phiên bản bản ghi mới nhất dựa trên thời điểm cập nhật từ nguồn, chuẩn hóa định dạng và khử trùng lặp cho năm bảng thực thể danh mục (`geolocation`, `categories`, `customers`, `sellers`, `products`).
   - *Xử lý thực thể giao dịch và kiểm định chất lượng:* Áp dụng đồng bộ các quy tắc kiểm tra khóa chính, thời điểm đặt mua, sáu quy tắc dòng thời gian (A1–A6) và toàn vẹn khóa ngoại cho bốn bảng giao dịch (`orders`, `order_items`, `order_payments`, `order_reviews`). Các bản ghi hợp lệ được ghi vào tầng Silver theo chuẩn 3NF, trong khi toàn bộ bản ghi vi phạm được tách luồng ghi vào bảng cách ly `silver_rejected_records` kèm mã lỗi và dữ liệu gốc dạng JSON.

4. **Giai đoạn 4 – Tổng hợp tầng Gold, hoán đổi bảng ClickHouse và phục vụ phân tích:**
   Ở giai đoạn hoàn thiện dữ liệu phân tích, hệ thống thực thi đồng thời hai nhánh biến đổi và nạp phục vụ:
   - *Xây dựng và xuất bản tầng Gold:* Spark tổng hợp tám bảng lược đồ hình sao phục vụ phân tích thị trường và 27 bảng hiệu suất gian hàng, sau đó kết xuất toàn bộ kết quả ra định dạng tệp cột Parquet tại vùng xuất bản trung gian.
   - *Nạp và hoán đổi bảng nguyên tử trên ClickHouse:* Dịch vụ khởi tạo và nạp dữ liệu của ClickHouse đọc trực tiếp các tệp Parquet từ vùng xuất bản trên kho lưu trữ đối tượng vào các bảng tạm. Ngay khi quá trình nạp hoàn tất và kiểm tra hợp lệ, hệ thống thực thi thao tác hoán đổi bảng nguyên tử để chuyển đổi tức thời giữa bảng tạm và bảng chính thức trong cả hai cơ sở dữ liệu phục vụ thị trường và người bán, đồng thời duy trì hoạt động ổn định cho chín khung nhìn phân tích. Cơ chế hoán đổi không gián đoạn này bảo đảm Power BI Desktop và ứng dụng Streamlit luôn truy vấn được dữ liệu mới nhất với độ trễ thấp trong mọi thời điểm.

# Chương 5. Trực quan hóa dữ liệu và phân tích nghiệp vụ [main.tex:L1093]

## 5.1 Hệ thống bảng điều khiển phân tích [main.tex:L1097]
<!-- label: sec:dashboards-detail -->

Tầng phục vụ của hệ thống được hiện thực hóa thành hai phân hệ bảng điều khiển độc lập, mỗi phân hệ hướng tới một nhóm người dùng với nhu cầu ra quyết định khác nhau.
- **Phân hệ Quản trị Thị trường và Điều hành** được xây dựng trên Power BI. Phân hệ phục vụ Ban giám đốc sàn thương mại điện tử với góc nhìn vĩ mô toàn sàn, trả lời các câu hỏi phân tích RQ1–RQ5 về sức khỏe kinh doanh, mở rộng địa lý, cơ cấu ngành hàng, hành vi khách hàng và mạng lưới người bán.
- **Phân hệ Quản trị Vận hành Gian hàng** được xây dựng dưới dạng ứng dụng web Streamlit. Phân hệ phục vụ từng Người bán với góc nhìn vi mô trong phạm vi gian hàng của mình, hỗ trợ tự giám sát doanh thu, sản phẩm, khách hàng và chất lượng vận hành đơn hàng.

### 5.1.1 Phân hệ Quản trị Thị trường và Điều hành [main.tex:L1107]

Phân hệ điều hành thị trường tích hợp 17 bảng dữ liệu, được cấu trúc thành năm trang báo cáo chuyên đề đi từ tổng quan sức khỏe toàn sàn xuống bốn quyết định phân bổ nguồn lực cốt lõi. Đặc tả tổng hợp của năm trang được trình bày tại Bảng \ref{tab:powerbi-pages-spec}.

[TABLE | line: main.tex:L1112-L1134 | type: longtable | label: tab:powerbi-pages-spec | caption: Đặc tả cấu trúc năm trang bảng điều khiển điều hành thị trường và liên kết câu hỏi phân tích]

| **Trang báo cáo điều hành** | **Mã RQ** | **Cấu trúc thành phần thị giác** |
|---|---|---|
| Trang 1: Tổng quan kinh doanh | **RQ1**, **RQ4** | 8 thẻ chỉ số + 4 biểu đồ (1 kết hợp cột – đường, 2 đường xu hướng, 1 cột cụm) |
| Trang 2: Khu vực địa lý | **RQ2** | 5 thẻ chỉ số + 2 bộ chọn tham số + 4 biểu đồ (1 bản đồ hành chính, 1 phân tán, 1 đường, 1 cột) |
| Trang 3: Danh mục ngành hàng | **RQ3** | 5 thẻ chỉ số + 4 biểu đồ (1 phân tán 4 góc phần tư, 2 kết hợp cột – đường, 1 thanh ngang xếp chồng) |
| Trang 4: Hành vi khách hàng | **RQ4** | 4 thẻ chỉ số + 5 biểu đồ (1 ma trận nhiệt, 1 cột phân phối, 1 kết hợp, 1 đường kép, 1 vành khuyên) |
| Trang 5: Nguồn cung người bán | **RQ5** | 4 thẻ chỉ số + 4 biểu đồ (1 ma trận nhiệt, 1 cột cụm, 1 miền xếp chồng, 1 phân tán bong bóng) |

#### 5.1.1.1 Trang 1 – Tổng quan kinh doanh [main.tex:L1137]

Trang mở đầu (Hình \ref{fig:pbi-page1-executive}) là điểm vào của Ban giám đốc trong mỗi kỳ họp điều hành. Trang trả lời câu hỏi RQ1 về sức khỏe tăng trưởng toàn sàn và cho một góc nhìn ban đầu cho RQ4 về cơ cấu tệp khách hàng. Thanh điều hướng bên trái cố định bộ chọn khoảng tháng báo cáo và bốn bộ lọc ngữ cảnh: vùng, bang, ngành hàng chính và hình thức thanh toán. Toàn bộ thẻ chỉ số và biểu đồ xu hướng được tính lại đồng thời theo ngữ cảnh đã chọn.

Nội dung trang được tổ chức từ tổng quan xuống chi tiết:
- **Dải 8 thẻ chỉ số** chia hai hàng. Hàng thứ nhất đo quy mô kỳ hiện hành: Tổng doanh thu $\text{GMV}_t$, số đơn hợp lệ $\lvert O_t^{\text{valid}} \rvert$, số khách hàng và số người bán hoạt động. Hàng thứ hai đo chất lượng và đà tăng trưởng: tỷ lệ giao đúng hạn, điểm đánh giá trung bình $\overline{S}_{\text{rev}}$, cùng tốc độ tăng trưởng so với quý trước $G_{\text{QoQ}}$ và so với cùng kỳ năm trước $G_{\text{YoY}}$.
- **Hai biểu đồ xu hướng doanh thu**: biểu đồ kết hợp cột – đường thể hiện doanh thu theo tháng; biểu đồ đường so sánh từng tháng của kỳ hiện hành với cùng tháng năm trước, giúp tách biến động mùa vụ khỏi tăng trưởng thực chất.
- **Hai biểu đồ chất lượng và khách hàng**: biểu đồ cột cụm phân bổ số khách và tỷ trọng GMV theo 6 phân khúc RFM tính trên $(R_u, F_u, M_u)$; biểu đồ đường theo dõi điểm đánh giá $\overline{S}_{\text{rev}}$ theo tháng.

Đặt quy mô, tốc độ tăng trưởng và chất lượng dịch vụ trên cùng một màn hình giúp Ban giám đốc phân biệt tăng trưởng bền vững với tăng trưởng đánh đổi trải nghiệm khách hàng, trước khi đi sâu vào bốn trang chuyên đề tiếp theo.

[FIGURE | line: main.tex:L1150-L1155 | label: fig:pbi-page1-executive | file: assets/ch5-powerBI.pdf (page=1) | caption: Giao diện Trang 1 – Tổng quan kinh doanh trên phân hệ điều hành thị trường]

#### 5.1.1.2 Trang 2 – Khu vực địa lý [main.tex:L1157]

Trang khu vực (Hình \ref{fig:pbi-page2-geo}) phục vụ câu hỏi RQ2: nhu cầu tiêu dùng và mức độ thâm nhập thị trường phân bố thế nào giữa các bang và vùng kinh tế. Ngoài các bộ lọc ngữ cảnh dùng chung, trang có 2 bộ chọn tham số điều khiển bản đồ. Bộ chọn *Chỉ số* chuyển đại lượng tô màu giữa GMV, số đơn, số khách hàng, số người bán và $G_{\text{QoQ}}$. Bộ chọn *Cấp độ* chuyển độ phân giải không gian giữa cấp bang và cấp vùng. Nhờ vậy, một bản đồ duy nhất thay được nhiều bản đồ tĩnh.

Dải 5 thẻ chỉ số đầu trang tóm tắt khu vực đang lọc: Tổng doanh thu $\text{GMV}_t$, Tốc độ tăng trưởng so với cùng kỳ năm trước $G_{\text{YoY}}$, tỷ trọng cước vận chuyển $F_{\text{ratio}}$, tỷ lệ giao trễ $R_{\text{late}}$ và điểm đánh giá trung bình $\overline{S}_{\text{rev}}$. Bên dưới là bốn biểu đồ:
- *Bản đồ hành chính tô màu* theo chỉ số và cấp độ đang chọn.
- *Biểu đồ đường* theo dõi tỷ trọng GMV của từng vùng theo tháng, cho thấy sự dịch chuyển cơ cấu địa lý.
- *Ma trận cơ hội dạng phân tán* đặt mật độ thâm nhập $P_{r,t}$ (thang logarit) đối chiếu với $G_{\text{YoY}}$. Kích thước điểm biểu diễn $\text{GMV}_t$ của từng bang.
- *Biểu đồ cột* xếp hạng $\text{GMV}_t$ theo bang, sắp giảm dần và tô màu theo vùng kinh tế, dùng để so sánh quy mô và đánh giá mức độ tập trung doanh thu giữa các địa bàn.

Kết hợp quy mô, mức thâm nhập và đà tăng trưởng, giúp Ban giám đốc phân loại được các địa bàn cần bảo vệ thị phần và các địa bàn còn dư địa mở rộng, làm căn cứ phân bổ ngân sách phát triển theo vùng.

[FIGURE | line: main.tex:L1171-L1176 | label: fig:pbi-page2-geo | file: assets/ch5-powerBI.pdf (page=2) | caption: Giao diện Trang 2 – Khu vực địa lý trên phân hệ điều hành thị trường]

#### 5.1.1.3 Trang 3 – Danh mục ngành hàng [main.tex:L1178]

Trang ngành hàng (Hình \ref{fig:pbi-page3-category}) giải đáp câu hỏi RQ3 về sự phân hóa đóng góp doanh thu, tốc độ tăng trưởng và chất lượng dịch vụ giữa các danh mục.

Dải 5 thẻ chỉ số đầu trang gồm $\text{GMV}_t$ của ngành, $G_{\text{QoQ}}$, $G_{\text{YoY}}$, điểm đánh giá trung bình $\overline{S}_{\text{rev}}$ và tỷ lệ đơn thất thoát $R_{\text{loss}}$. Bốn biểu đồ phân tích gồm:
- *Ma trận tăng trưởng ngành* dạng phân tán, chia 4 góc phần tư. Trục hoành là thị phần $S_{c,t}$, trục tung là $G_{\text{YoY}}$. Màu điểm phân loại ngành thành bốn nhóm chiến lược.
  - Ngôi sao: Ngành đã lớn và vẫn đang lớn nhanh. Đây là ứng viên ưu tiên đầu tư.
  - Trụ cột đang chững lại: Ngành đang gánh doanh thu nhưng lớn chậm hơn thị trường. Nên giữ, nhưng cần tìm hiểu vì sao chậm lại.
  - Đang lên: Ngành còn nhỏ nhưng tăng nhanh. Có thể chọn vài ngành để nuôi thành ngôi sao.
  - Tụt lại: Ngành nhỏ và tăng chậm hơn thị trường. Không nên ưu tiên ngân sách.

- *Biểu đồ kết hợp doanh thu – chất lượng* cho các ngành dẫn đầu: cột $\text{GMV}_t$ đặt cạnh hai đường $\overline{S}_{\text{rev}}$ (thang 1–5 sao) và tỷ lệ hủy đơn $R_{\text{loss}}$ giúp Ban giám đốc xem xét đầu tư vào các ngành có tỷ trọng doanh thu cao nhưng tỷ lệ khiếu nại, hoàn trả lớn.
- *Biểu đồ kết hợp theo tầng giá*: tỷ trọng sản lượng và tỷ trọng GMV theo từng tầng giá, kèm đường tỷ trọng phí vận chuyển.
- *Biểu đồ thanh ngang xếp chồng* phân rã cấu trúc giá hàng và phí vận chuyển theo ngành, đối chiếu với tỷ lệ cước phí vận chuyển $F_{\text{ratio}}$.

Trang giúp Ban giám đốc phân loại danh mục theo vai trò chiến lược và phát hiện ngành tăng trưởng nhưng chất lượng suy giảm, từ đó định hướng ngân sách khuyến mãi và chính sách vận chuyển theo ngành.

[FIGURE | line: main.tex:L1198-L1203 | label: fig:pbi-page3-category | file: assets/ch5-powerBI-2.pdf (page=3) | caption: Giao diện Trang 3 – Danh mục ngành hàng trên phân hệ điều hành thị trường]

#### 5.1.1.4 Trang 4 – Hành vi và trải nghiệm khách hàng [main.tex:L1205]

Trang khách hàng (Hình \ref{fig:pbi-page4-customer}) phục vụ câu hỏi RQ4 về cơ cấu tệp khách hàng theo hành vi mua sắm. Ngoài bộ chọn kỳ và các bộ lọc ngữ cảnh dùng chung, trang có thêm bộ lọc phân khúc RFM. Bộ lọc này cho phép thu hẹp toàn bộ trang về một trong 6 phân khúc để so sánh hành vi giữa các nhóm khách hàng.

Dải 4 thẻ chỉ số đầu trang đo tổng số khách hàng, giá trị đơn trung bình $\text{AOV}_t$, tỷ lệ khách hàng mua lại và số mặt hàng trung bình mỗi đơn. Năm biểu đồ phân tích gồm:
- *Ma trận nhiệt thứ $\times$ giờ* phân bố số đơn hợp lệ theo thời điểm đặt hàng, nhận diện khung giờ cao điểm.
- *Biểu đồ cột phân phối* tỷ lệ khách theo khoảng thời gian từ đơn đầu tới đơn thứ hai.
- *Biểu đồ kết hợp* tỷ trọng đơn và $\text{AOV}_t$ theo số kỳ trả góp.
- *Biểu đồ đường kép* theo dõi song song $R_{\text{late}}$ và $R_{\text{neg}}$ theo tháng, đối chiếu chất lượng giao vận với mức độ không hài lòng.
- *Biểu đồ vành khuyên* thể hiện cơ cấu hình thức thanh toán theo số đơn.

Kết hợp các góc nhìn trên, Ban giám đốc xác định được thời điểm, phương thức và nhóm khách cần ưu tiên trong chương trình giữ chân khách hàng, đồng thời theo dõi tác động của hậu cần lên trải nghiệm.

[FIGURE | line: main.tex:L1220-L1225 | label: fig:pbi-page4-customer | file: assets/ch5-powerBI-2.pdf (page=4) | caption: Giao diện Trang 4 – Hành vi và trải nghiệm khách hàng trên phân hệ điều hành thị trường]

#### 5.1.1.5 Trang 5 – Nguồn cung và chất lượng người bán [main.tex:L1227]

Trang người bán (Hình \ref{fig:pbi-page5-seller}) giải đáp câu hỏi RQ5 về phân bổ mạng lưới nhà bán theo quy mô, mức độ duy trì, cân đối cung – cầu và chất lượng thực thi đơn hàng.

Dải 4 thẻ chỉ số đầu trang gồm: mật độ người bán trên quy mô khách hàng của khu vực; độ lệch cung – cầu; tỷ lệ đơn giao liên vùng; và tương quan giữa thời gian giao hàng thực tế trung bình $\overline{D}_{\text{act}}$ với thời gian cam kết giao hàng. Bốn biểu đồ phân tích gồm:
- *Ma trận nhiệt lệch pha cung – cầu* theo vùng $\times$ ngành hàng, phân biệt ô thiếu cung nội vùng với ô dư cung.
- *Biểu đồ cột cụm* so sánh tỷ trọng số người bán với tỷ trọng GMV theo từng tầng người bán, thể hiện mức độ tập trung doanh thu.
- *Biểu đồ miền xếp chồng* phân rã GMV theo tháng theo nhóm người bán gia nhập (quý có đơn đầu tiên), phản ánh khả năng duy trì của từng thế hệ đối tác.
- *Biểu đồ phân tán bong bóng* định vị từng người bán theo tỷ lệ giao đúng hạn và điểm đánh giá, kích thước theo GMV, kèm đường trung vị chia vùng chất lượng.

Trang giúp Ban giám đốc khoanh vùng những cặp vùng – ngành cần thu hút thêm người bán và nhóm đối tác cần hỗ trợ cải thiện vận hành, làm cơ sở cho chính sách phát triển đối tác bán hàng.

[FIGURE | line: main.tex:L1241-L1246 | label: fig:pbi-page5-seller | file: assets/ch5-powerBI-2.pdf (page=5) | caption: Giao diện Trang 5 – Nguồn cung và chất lượng người bán trên phân hệ điều hành thị trường]

### 5.1.2 Phân hệ Quản trị Vận hành Gian hàng [main.tex:L1248]

*Phần của em Huy - phần này mục đích là mô tả về chức năng mỗi trang em sẽ cung cấp hoặc vẽ là gì nha, đừng đưa vào kiểu insight hay số liệu thống kê cụ thể tại một thời điểm hoặc của 1 seller nha.*

#### 5.1.2.1 Trang 1 – Tổng quan doanh thu và sản phẩm [main.tex:L1253]

Trang Tổng quan doanh thu & sản phẩm cung cấp cái nhìn khái quát về kết quả bán hàng của cửa hàng trong khoảng thời gian được lựa chọn. Nội dung phân tích kết hợp các chỉ số doanh thu, khối lượng đơn hàng và hiệu quả tiêu thụ sản phẩm, giúp Seller nhanh chóng xác định tình hình hoạt động cũng như những sản phẩm, danh mục đóng góp nhiều nhất vào doanh thu.

[TABLE | line: main.tex:L1257-L1275 | type: table | label: tab:seller-sales-overview-kpis | caption: Các chỉ số tổng quan doanh thu và sản phẩm]

| **Chỉ số** | **Phương pháp tính** | **Ý nghĩa** |
|---|---|---|
| Doanh thu tháng gần nhất | Tổng doanh thu của tháng mới nhất có giao dịch trong khoảng lọc | Phản ánh kết quả của tháng gần nhất có dữ liệu. |
| Tổng doanh thu trong kỳ | $\operatorname{SUM}(\text{revenue})$ | Đánh giá quy mô giá trị hàng hóa bán ra. |
| Số đơn hàng trong kỳ | $\operatorname{COUNT}(\operatorname{DISTINCT}(\text{order\_id}))$ | Xác định khối lượng đơn hàng phát sinh. |
| Số lượng sản phẩm đã bán | Số dòng sản phẩm–đơn hàng | Phản ánh khối lượng sản phẩm được ghi nhận bán ra. |

[FIGURE | line: main.tex:L1276-L1280 | label: N/A | file: assets/Trang_1_Tong_quan_doanh_thu_và_san_pham.png | caption: Trang 1 – Tổng quan doanh thu và sản phẩm]

#### 5.1.2.2 Trang 2 – Tình hình kinh doanh tháng [main.tex:L1282]

Trang Tình hình kinh doanh tháng cung cấp báo cáo tổng hợp về hoạt động kinh doanh của cửa hàng theo tháng, hỗ trợ Seller đánh giá kết quả bán hàng, hiệu quả vận hành, thị trường tiêu thụ và mức độ hài lòng của khách hàng.

[FIGURE | line: main.tex:L1285-L1290 | label: fig:seller-monthly-business | file: assets/Trang_2_Tinh_hinh_kinh_doanh_thang.png | caption: Trang 2 - Tình hình kinh doanh tháng]

**Chức năng chính:**
- Lựa chọn năm và tháng cần phân tích.
- Tổng hợp các KPI về doanh thu, số đơn hàng, số sản phẩm bán ra, khách hàng, giá trị trung bình mỗi đơn, tỷ lệ hủy đơn, tỷ lệ giao trễ và điểm đánh giá trung bình.
- So sánh kết quả kinh doanh với tháng trước thông qua tỷ lệ tăng trưởng MoM.
- Phân tích diễn biến doanh thu, số đơn hàng, cơ cấu danh mục và các sản phẩm bán chạy.
- Đánh giá trạng thái đơn hàng và hiệu quả giao nhận.
- Phân tích thị trường theo khu vực địa lý và biến động thứ hạng doanh thu giữa các tháng.
- Thống kê khách hàng mới, khách hàng quay lại, khách hàng được giữ chân và khách hàng rời bỏ.
- Phân tích nhu cầu mua hàng theo giờ trong ngày, ngày trong tuần và đánh giá của khách hàng.
- Tự động tổng hợp những kết quả kinh doanh nổi bật trong tháng.

**Các biểu đồ và thành phần trực quan sử dụng:**

[TABLE | line: main.tex:L1307-L1331 | type: table | label: tab:seller-monthly-visuals | caption: Các biểu đồ và thành phần trực quan trên trang Tình hình kinh doanh tháng]

| **Loại biểu đồ** | **Nội dung thể hiện** |
|---|---|
| Thẻ KPI và Delta Metric | Các chỉ số kinh doanh và mức biến động so với tháng trước. |
| Biểu đồ đường | Diễn biến doanh thu và số đơn hàng theo ngày. |
| Biểu đồ cột ngang | Top 10 danh mục, sản phẩm và khu vực theo các chỉ tiêu kinh doanh. |
| Biểu đồ Donut | Cơ cấu trạng thái đơn hàng và tỷ trọng các mức đánh giá. |
| Biểu đồ đường nhiều chuỗi | Biến động thứ hạng doanh thu giữa các khu vực qua hai tháng. |
| Biểu đồ cột đứng | Phân nhóm khách hàng, số đơn hàng theo giờ và ngày trong tuần, cùng mức điểm đánh giá. |
| Bảng dữ liệu | Thống kê chi tiết danh mục, sản phẩm, giao nhận, khu vực, khách hàng và phản hồi tiêu cực. |

Thông qua trang, Seller có thể đánh giá toàn diện kết quả kinh doanh hàng tháng, nhận diện xu hướng thay đổi và xác định những vấn đề cần cải thiện trong hoạt động bán hàng cũng như vận hành cửa hàng.

#### 5.1.2.3 Trang 3 – Tình hình kinh doanh ngày [main.tex:L1337]

Trang Tình hình kinh doanh ngày cung cấp báo cáo chi tiết về kết quả bán hàng và hiệu quả vận hành trong một ngày cụ thể, giúp Seller theo dõi biến động kinh doanh ngắn hạn và nhận diện những vấn đề cần chú ý.

[FIGURE | line: main.tex:L1341-L1346 | label: fig:seller-daily-business | file: assets/Trang_3_Tinh_hinh_kinh_doanh_ngay.png | caption: Trang 3 - Tình hình kinh doanh ngày]

**Chức năng chính:**
- Lựa chọn năm, tháng và ngày cần phân tích.
- Tổng hợp tám KPI về doanh thu, số đơn hàng, số sản phẩm bán ra, số khách hàng, giá trị trung bình mỗi đơn, tỷ lệ hủy đơn, tỷ lệ giao trễ và điểm đánh giá trung bình.
- So sánh kết quả kinh doanh với ngày liền trước thông qua tỷ lệ tăng trưởng DoD.
- Phân tích số đơn hàng theo từng giờ và xác định khung giờ cao điểm.
- Phân tích doanh thu, số lượng bán theo danh mục và thống kê chi tiết sản phẩm.
- Đánh giá trạng thái đơn hàng và hiệu quả giao nhận.
- Phân tích sự phân bố doanh thu, đơn hàng và khách hàng theo khu vực địa lý.
- Thống kê điểm đánh giá và tỷ lệ đánh giá thấp của khách hàng.

**Các biểu đồ và thành phần trực quan sử dụng:**

[TABLE | line: main.tex:L1361-L1381 | type: table | label: tab:seller-daily-visuals | caption: Các biểu đồ và thành phần trực quan trên trang Tình hình kinh doanh ngày]

| **Loại biểu đồ** | **Nội dung thể hiện** |
|---|---|
| Thẻ KPI và Delta Metric | Các chỉ số kinh doanh và mức biến động so với ngày trước. |
| Biểu đồ cột đứng | Số đơn hàng theo 24 khung giờ và số đơn theo từng mức đánh giá. |
| Biểu đồ cột ngang | Top 10 danh mục theo doanh thu, số lượng bán và Top 10 khu vực theo doanh thu, số đơn hàng. |
| Biểu đồ Donut | Cơ cấu trạng thái đơn hàng và tỷ trọng các mức đánh giá từ 1–5 sao. |
| Bảng dữ liệu | Thống kê chi tiết danh mục, sản phẩm, hiệu quả giao nhận và khu vực địa lý. |

Trang giúp Seller nắm bắt tình hình kinh doanh hằng ngày, xác định khung giờ bán hàng cao điểm, danh mục nổi bật và theo dõi chất lượng vận hành cũng như trải nghiệm mua sắm của khách hàng.

#### 5.1.2.4 Trang 4 – Khách hàng và địa lý [main.tex:L1385]

Trang Khách hàng và địa lý tập trung phân tích hành vi mua sắm, tần suất đặt hàng, mức chi tiêu và sự phân bố khách hàng theo khu vực địa lý. Đồng thời, hệ thống áp dụng phương pháp RFM để phân khúc khách hàng, giúp Seller nhận diện các nhóm khách hàng có giá trị và đánh giá khả năng duy trì khách hàng.

[FIGURE | line: main.tex:L1389-L1394 | label: fig:seller-customer-geo | file: assets/Trang_4_Khach_hang_va_dia_ly.png | caption: Trang 4 - Khách hàng và địa lý]

**Chức năng chính:**
- Lọc dữ liệu theo các đơn hàng đã giao thành công hoặc toàn bộ đơn hàng.
- Tổng hợp các KPI về số khách hàng, tổng số đơn hàng, số đơn trung bình mỗi khách, chi tiêu trung bình và tỷ lệ mua lại.
- Phân tích tần suất đặt hàng và phân nhóm khách hàng theo mức chi tiêu.
- So sánh tỷ trọng và tổng chi tiêu giữa khách hàng mua một lần và khách hàng mua lại.
- Thống kê và xếp hạng khách hàng có tổng chi tiêu cao nhất.
- Phân khúc khách hàng theo phương pháp RFM dựa trên thời điểm mua gần nhất, tần suất mua và tổng giá trị chi tiêu.
- Phân tích sự phân bố khách hàng, doanh thu và số đơn hàng theo khu vực địa lý.

**Các biểu đồ và thành phần trực quan sử dụng:**

[TABLE | line: main.tex:L1408-L1428 | type: table | label: tab:seller-customer-geo-visuals | caption: Các biểu đồ và thành phần trực quan trên trang Khách hàng và địa lý]

| **Loại biểu đồ** | **Nội dung thể hiện** |
|---|---|
| Thẻ KPI | Tổng quan quy mô khách hàng, tần suất mua, mức chi tiêu và tỷ lệ mua lại. |
| Biểu đồ cột | Phân bố tần suất đặt hàng, mức chi tiêu, doanh thu theo nhóm khách hàng, phân khúc RFM và khu vực địa lý. |
| Biểu đồ Donut | Tỷ trọng khách hàng mua một lần, mua lại và các phân khúc RFM. |
| Bản đồ địa lý | Phân bố hoạt động mua hàng theo tọa độ địa lý; kích thước điểm thể hiện số đơn hàng và màu sắc thể hiện doanh thu. |
| Bảng dữ liệu | Danh sách khách hàng chi tiêu cao, thông tin chi tiết RFM và thống kê khách hàng theo từng bang. |

Trang giúp Seller hiểu rõ đặc điểm và giá trị của từng nhóm khách hàng, đánh giá mức độ trung thành, nhận diện khách hàng tiềm năng và xác định những thị trường có đóng góp lớn vào kết quả kinh doanh của cửa hàng.

#### 5.1.2.5 Trang 5 – Đơn hàng và vận hành [main.tex:L1432]

Trang Đơn hàng và vận hành tập trung phân tích tình trạng xử lý đơn hàng, hiệu quả giao nhận và chất lượng trải nghiệm khách hàng, giúp Seller theo dõi hoạt động vận hành và nhận diện những vấn đề ảnh hưởng đến hiệu quả kinh doanh.

[FIGURE | line: main.tex:L1436-L1441 | label: fig:seller-order-operations | file: assets/Trang_5_Don_hang_va_van_hanh.png | caption: Trang 5 - Đơn hàng và vận hành]

**Chức năng chính:**
- Phân tích số lượng và cơ cấu đơn hàng theo từng trạng thái.
- Theo dõi xu hướng số lượng đơn hàng theo ngày và tháng.
- Phân tích số đơn hàng theo giờ trong ngày và ngày trong tuần, xác định thời điểm mua hàng cao điểm.
- Theo dõi các KPI về tỷ lệ hủy đơn, thời gian giao hàng trung bình, số đơn giao trễ và tỷ lệ giao trễ.
- Phân tích thời gian giao hàng trễ theo khu vực địa lý và danh mục sản phẩm.
- Thống kê điểm đánh giá trung bình, số đơn được đánh giá và tỷ lệ đánh giá thấp.
- Phân tích đánh giá khách hàng theo khu vực và danh mục sản phẩm.
- Cung cấp danh sách các đơn hàng có đánh giá thấp từ 1–2 sao, kết hợp thông tin giao nhận và nội dung phản hồi.
- Tra cứu chi tiết đơn hàng theo mã đơn, bao gồm thông tin khách hàng, địa lý, trạng thái, danh sách sản phẩm và giá trị đơn hàng thuộc cửa hàng.

**Các biểu đồ và thành phần trực quan sử dụng:**

[TABLE | line: main.tex:L1457-L1483 | type: table | label: tab:seller-order-ops-visuals | caption: Các biểu đồ và thành phần trực quan trên trang Đơn hàng và vận hành]

| **Loại biểu đồ** | **Nội dung thể hiện** |
|---|---|
| Thẻ KPI | Các chỉ số giao nhận, hủy đơn, đánh giá khách hàng và thời điểm đặt hàng cao điểm. |
| Biểu đồ đường | Xu hướng số đơn hàng theo ngày, tháng và chênh lệch thời gian giao hàng so với dự kiến theo tháng. |
| Biểu đồ cột đứng | Số đơn theo trạng thái, giờ trong ngày, ngày trong tuần và mức điểm đánh giá. |
| Biểu đồ cột ngang | Thời gian giao trễ trung bình theo khu vực và danh mục sản phẩm. |
| Biểu đồ Donut | Tỷ trọng đơn hàng theo từng trạng thái. |
| Biểu đồ Donut | Cơ cấu đánh giá khách hàng từ 1–5 sao. |
| Biểu đồ cột nhóm | So sánh các mức đánh giá theo khu vực và danh mục sản phẩm. |
| Bảng dữ liệu | Danh sách đánh giá thấp và thông tin chi tiết đơn hàng. |

Trang giúp Seller đánh giá hiệu quả xử lý đơn hàng, nhận diện những khu vực và danh mục thường xảy ra tình trạng giao trễ, đồng thời theo dõi phản hồi của khách hàng để cải thiện chất lượng vận hành và trải nghiệm mua sắm.

## 5.2 Kịch bản ứng dụng [main.tex:L1487]

### 5.2.1 Phân hệ Quản trị Thị trường và Điều hành [main.tex:L1488]

Trong thực tiễn điều hành sàn thương mại điện tử đa nhà bán hàng, bài toán trọng tâm của Ban giám đốc nằm ở việc xác định đúng trọng điểm ưu tiên để tối ưu hóa lợi nhuận và tốc độ tăng trưởng. Với đặc thù quy mô giao dịch theo ngày trên bộ dữ liệu Olist tương đối phân tán, Ban giám đốc tổ chức phiên họp điều hành định kỳ theo chu kỳ hàng quý nhằm đánh giá toàn diện sức khỏe kinh doanh của nền tảng và phê duyệt kế hoạch phân bổ ngân sách đầu tư cho quý kế tiếp trên bốn trục chiến lược: *Địa bàn – Ngành hàng – Khách hàng – Nguồn cung người bán*.

Kịch bản dưới đây minh họa luồng phân tích tương tác trong phiên họp đánh giá Quý 1/2018 (từ ngày 01/01/2018 đến hết ngày 31/03/2018) trên năm trang của Phân hệ Quản trị Thị trường và Điều hành (Bảng \ref{tab:powerbi-pages-spec}), qua đó giải đáp trọn vẹn chuỗi câu hỏi phân tích từ RQ1 đến RQ5 (Bảng \ref{tab:research-questions}).

#### 5.2.1.1 Bước 1 – Đánh giá sức khỏe tổng thể toàn sàn [main.tex:L1494]

Mở đầu phiên họp, Ban giám đốc sử dụng Trang 1 (Hình \ref{fig:pbi-page1-executive-kich-ban}) để thiết lập bức tranh nền về quy mô tăng trưởng và chất lượng phục vụ trên toàn hệ thống trong Quý 1/2018:

[FIGURE | line: main.tex:L1499-L1504 | label: fig:pbi-page1-executive-kich-ban | file: assets/ch5-powerBI.pdf (page=1) | caption: Đánh giá sức khỏe tổng thể toàn sàn trong Quý 1/2018]

- **Quy mô giao dịch và đà tăng trưởng vượt bậc:** Trong ba tháng của Quý 1/2018, tổng giá trị giao dịch $\text{GMV}_t$ duy trì ổn định quanh ngưỡng $1\text{ triệu }\text{BRL}/\text{tháng}$ (tổng quý đạt $3{,}23\text{ triệu }\text{BRL}$ trên quy mô $21\text{ nghìn}$ đơn hàng hợp lệ và $1.370$ nhà bán hàng hoạt động). Khi đặt trong tương quan đối chiếu song song theo chuỗi thời gian, sàn đạt mức tăng trưởng $G_{\text{QoQ}} = +15{,}4\%$ so với quý liền kề và tăng trưởng vượt bậc $G_{\text{YoY}} = +282{,}0\%$ so với cùng kỳ năm 2017, khẳng định động lực mở rộng quy mô thực chất chứ không chỉ mang tính mùa vụ.
- **Sự mất cân đối trong cơ cấu tệp khách hàng RFM:** Đối chiếu phân bố theo bộ chỉ số $(R_u, F_u, M_u)$ cho thấy nền tảng đang phụ thuộc rất lớn vào nguồn thu hút mới, khi nhóm *Khách mới* chiếm tới $38{,}8\%$ số khách hàng và đóng góp $38{,}6\%$ $\text{GMV}_t$. Ngược lại, hai nhóm mang lại giá trị bền vững cao nhất là *Champions* ($1{,}3\%$ khách hàng, $2{,}5\%$ $\text{GMV}_t$) và *Loyal – cần giữ chân* ($1{,}7\%$ khách hàng, $3{,}1\%$ $\text{GMV}_t$) cộng gộp chỉ chiếm $3{,}0\%$ lượng khách và $5{,}6\%$ doanh thu; đồng thời tỷ lệ nhóm *Đã rời bỏ* ($24{,}2\%$ khách hàng) và *Giá trị cao sắp mất* ($14{,}7\%$ khách hàng, nắm giữ tới $27{,}4\%$ $\text{GMV}_t$) đang ở mức đáng lưu ý.
- **Tín hiệu cảnh báo về chất lượng phục vụ:** Song hành với đà tăng mạnh của $\text{GMV}_t$, điểm đánh giá trung bình toàn quý $\overline{S}_{\text{rev}}$ chỉ đạt $3{,}88/5\text{ sao}$ (tỷ lệ giao đúng hạn đạt $87{,}1\%$). Đáng chú ý, biểu đồ xu hướng theo tháng cho thấy $\overline{S}_{\text{rev}}$ suy giảm liên tục qua cả ba tháng và rơi xuống dưới ngưỡng chuẩn $4{,}0\text{ sao}$ từ tháng 2/2018. Đặt ra yêu cầu bắt buộc phải truy nguyên nguyên nhân gốc rễ ở các bước phân tích chuyên sâu kế tiếp.

#### 5.2.1.2 Bước 2 – Khoanh vùng địa bàn đầu tư trọng điểm [main.tex:L1512]

Từ bức tranh tổng quan, Ban giám đốc chuyển sang Trang 2 (Hình \ref{fig:pbi-page2-geo-kich-ban}) để giải quyết quyết định phân bổ đầu tiên: xác định khu vực và bang mục tiêu nhằm tập trung nguồn lực mở rộng thị trường.

[FIGURE | line: main.tex:L1516-L1521 | label: fig:pbi-page2-geo-kich-ban | file: assets/ch5-powerBI.pdf (page=2) | caption: Đánh giá mức độ tập trung doanh thu và thâm nhập thị trường giữa 5 vùng kinh tế và 27 bang (Quý 1/2018)]

- **Độ tập trung không gian nghiêng mạnh về vùng Đông Nam:** Bản đồ hành chính kết hợp biểu đồ tỷ trọng doanh thu theo tháng cho thấy mật độ tiêu dùng và doanh thu phân bố không đồng đều trên lãnh thổ Brazil — tập trung dày đặc tại vùng Đông Nam (*Sudeste*) và thưa dần khi dịch chuyển sâu vào các vùng nội địa (*Centro-Oeste*, *Norte*). Riêng vùng kinh tế *Sudeste* đóng góp ổn định hơn $60\%$ tổng $\text{GMV}_t$ toàn sàn xuyên suốt Quý 1/2018.
- **Định vị bang đầu tàu tăng trưởng:** Trên biểu đồ cột xếp hạng $\text{GMV}_t$ theo 27 bang, bang **São Paulo** (SP) dẫn đầu tuyệt đối về quy mô giao dịch (đạt $1{,}21\text{ triệu }\text{BRL}$), giữ vai trò động lực chính của toàn vùng *Sudeste*. Đối chiếu sang ma trận cơ hội giữa mật độ thâm nhập $P_{r,t}$ và tốc độ tăng trưởng $G_{\text{YoY}}$, São Paulo tiếp tục thể hiện vị thế tối ưu khi vừa đạt mức độ thâm nhập thị trường cao, vừa duy trì đà tăng trưởng vượt mức trung bình toàn quốc ($G_{\text{YoY}} = +323{,}2\%$, $G_{\text{QoQ}} = +23{,}4\%$).
- **Thao tác lọc ngữ cảnh xuyên trang:** Trên cơ sở các tín hiệu định lượng trên, Ban giám đốc xác định São Paulo là địa bàn trọng điểm cho chu kỳ đầu tư kế tiếp và thực hiện thao tác chọn ngữ cảnh Vùng = Sudeste, Bang = SP (São Paulo) trên thanh điều hướng. Ngay sau thao tác lọc, toàn bộ hệ thống bảng điều khiển từ Trang 3 đến Trang 5 tự động tính toán lại trong phạm vi thị trường São Paulo.

#### 5.2.1.3 Bước 3 – Lựa chọn danh mục ngành hàng mũi nhọn tại São Paulo [main.tex:L1529]

Giữ nguyên bộ lọc ngữ cảnh tại bang São Paulo, Ban giám đốc tiếp cận Trang 3 (Hình \ref{fig:pbi-page3-category-kich-ban}) để xác định danh mục ngành hàng mũi nhọn cần ưu tiên ngân sách khuyến mãi và hỗ trợ tăng trưởng.

[FIGURE | line: main.tex:L1533-L1538 | label: fig:pbi-page3-category-kich-ban | file: assets/ch5-powerBI-2.pdf (page=3) | caption: Sàng lọc ngành hàng mũi nhọn và cấu trúc cước phí tại bang São Paulo (Quý 1/2018)]

- **Sàng lọc nhóm Ngôi sao và đối chiếu rủi ro vận hành:** Trên ma trận tăng trưởng bốn góc phần tư ($S_{c,t}$ đối chiếu $G_{\text{YoY}}$), Ban giám đốc thu hẹp phạm vi xem xét vào nhóm *Ngôi sao* — các danh mục vừa chiếm thị phần doanh thu lớn, vừa duy trì tốc độ tăng trưởng cao hơn mặt bằng chung. Tuy nhiên, việc chỉ nhìn vào tốc độ tăng trưởng là chưa đủ; khi đối chiếu sang biểu đồ kết hợp Doanh thu – Chất lượng (tỷ lệ hủy đơn bình quân tại São Paulo là $R_{\text{loss}} = 1{,}37\%$), bức tranh phân hóa trở nên rõ rệt:
  - **Danh mục ưu tiên đầu tư — Phụ kiện máy tính (`computers_accessories`):** Đây là ngành hàng dẫn đầu quy mô $\text{GMV}_t$ tại São Paulo, nằm vững trong nhóm *Ngôi sao*, đồng thời duy trì chất lượng phục vụ ổn định với điểm đánh giá $\overline{S}_{\text{rev}}$ tích cực (vượt ngưỡng $4{,}0\text{ sao}$) và tỷ lệ đơn thất thoát/hủy $R_{\text{loss}}$ ở mức thấp.
  - **Danh mục cảnh báo thận trọng — Mẹ và Bé (*Baby*):** Mặc dù cùng nằm ở góc phần tư *Ngôi sao*, biểu đồ kết hợp phát đi tín hiệu rủi ro rõ nét khi tỷ lệ hủy đơn $R_{\text{loss}}$ của ngành Mẹ và Bé tăng vọt lên mức cao hàng đầu trong nhóm 15 ngành dẫn đầu (vượt ngưỡng $2\%$). Ban giám đốc do đó tạm hoãn mở rộng ngân sách kích cầu đại trà cho danh mục này cho tới khi hoàn tất kiểm tra nguyên nhân hủy đơn.

- **Định vị phân khúc giá và rào cản cước phí:** Phân tích biểu đồ theo tầng giá cho thấy sức mua và doanh số tại São Paulo tập trung chủ yếu ở phân khúc giá thấp và tầm trung (các mức dưới $50\text{ BRL}$, $50\text{--}100\text{ BRL}$ và $100\text{--}200\text{ BRL}$). Trên biểu đồ thanh ngang cấu trúc giá – phí vận chuyển, ngành Phụ kiện máy tính ghi nhận tỷ trọng cước phí vận chuyển $F_{\text{ratio}}$ ở mức $11\%$ (so với $89\%$ giá trị sản phẩm) — tương đương mặt bằng các ngành tối ưu như `perfumery` hay `auto` ($11\%$) và thấp hơn đáng kể so với các ngành hàng cồng kềnh như `garden_tools` ($17\%$) hay `furniture_decor` ($16\%$). Dù vậy, đường tỷ trọng cước phí trên $\text{GMV}_t$ vẫn dốc lên rất mạnh ở phân khúc giá thấp (dưới $50\text{ BRL}$), đòi hỏi giải pháp tối ưu hóa khoảng cách giao vận nhằm giảm rào cản mua sắm.

#### 5.2.1.4 Bước 4 – Xác định hành vi khách hàng mục tiêu [main.tex:L1549]

Chuyển sang Trang 4 (Hình \ref{fig:pbi-page4-customer-kich-ban}) trong cùng ngữ cảnh bang São Paulo ($8.473$ khách hàng, $\text{AOV}_t = 139{,}99\text{ BRL}$, tỷ lệ khách hàng mua lại $4{,}76\%$ và trung bình $1{,}14\text{ sản phẩm}/\text{đơn}$), Ban giám đốc đồng thời thực hiện hai mục tiêu: phác họa hành vi mua sắm mục tiêu để thiết kế chương trình giữ chân khách hàng và truy nguyên nguyên nhân suy giảm $\overline{S}_{\text{rev}}$ đã cảnh báo từ Trang 1.

[FIGURE | line: main.tex:L1553-L1558 | label: fig:pbi-page4-customer-kich-ban | file: assets/ch5-powerBI-2.pdf (page=4) | caption: Phân tích hành vi khách hàng mục tiêu tại São Paulo (Quý 1/2018)]

- **Chân dung hành vi khách hàng mục tiêu:** Tổng hợp bốn biểu đồ hành vi giúp định hình cụ thể kịch bản tiếp cận và chuyển đổi tệp khách hàng mới sang khách hàng trung thành:
  - *Phương thức thanh toán ưu tiên:* Nhóm khách hàng sử dụng thẻ tín dụng chiếm tỷ trọng áp đảo ($75{,}93\%$ tổng số đơn), bỏ xa phương thức phiếu thanh toán *boleto* ($19{,}58\%$) và thẻ ghi nợ ($1{,}46\%$). Các chương trình ưu đãi liên kết ngân hàng và hoàn tiền thẻ tín dụng vì thế mang lại độ phủ cao nhất.
  - *Khung thời gian triển khai chiến dịch:* Ma trận nhiệt thứ $\times$ giờ cho thấy lưu lượng đặt đơn tập trung rõ rệt vào các ngày làm việc trong tuần (từ thứ Hai đến thứ Sáu), đạt đỉnh vào khung giờ trưa và đầu giờ chiều (đặc biệt tập trung từ $10\text{h}$ đến $16\text{h}$, đậm đặc nhất vào $13\text{h--}15\text{h}$), trong khi hai ngày cuối tuần sụt giảm mạnh. Đây là khung giờ vàng để phân bổ thông báo đẩy và chương trình khuyến mãi chớp nhoáng.
  - *Cửa sổ kích thích mua lại:* Trên biểu đồ phân phối khoảng cách giữa đơn hàng đầu tiên và đơn thứ hai, ngoài nhóm giao dịch lặp lại trong cùng ngày, chu kỳ quay lại tự nhiên phổ biến nhất rơi vào khoảng 1 đến 3 tháng. Các chiến dịch tái tiếp thị tự động cần được kích hoạt đúng trong giai đoạn này để ngăn chặn sự dịch chuyển sang nhóm rời bỏ.
  - *Cấu trúc giá trị đơn và trả góp:* Biểu đồ kết hợp số kỳ trả góp và $\text{AOV}_t$ phản ánh sự tương hợp chặt chẽ với phân tích tầng giá tại Trang 3: phần lớn đơn hàng tập trung vào các sản phẩm tầm giá thấp và vừa đi kèm số kỳ trả góp ngắn từ 1 đến 3 kỳ (trong đó thanh toán $1\text{ kỳ}$ chiếm tỷ trọng lớn nhất), còn các mức trả góp dài hơn chỉ gắn với các đơn hàng có $\text{AOV}_t$ cao.

- **Liên kết truy nguyên cảnh báo chất lượng từ Trang 1:** Đối chiếu biểu đồ đường kép giữa tỷ lệ giao hàng trễ hạn $R_{\text{late}}$ và tỷ lệ đánh giá tiêu cực $R_{\text{neg}}$ cho thấy mối tương quan dương rất chặt chẽ giữa hai đại lượng. Đáng chú ý, tỷ lệ giao trễ $R_{\text{late}}$ trong tháng 3/2018 đã tăng lên gần gấp $3$ lần so với tháng 1/2018, kéo theo sự gia tăng rõ rệt của tỷ lệ đơn không hài lòng $R_{\text{neg}}$ (tình trạng diễn ra đồng thời cả tại São Paulo lẫn trên quy mô toàn sàn). Phát hiện này khép lại chuỗi suy luận từ cảnh báo ở Trang 1: nút thắt giao nhận hậu cần chính là nguyên nhân trực tiếp kéo giảm điểm đánh giá trung bình $\overline{S}_{\text{rev}}$ của hệ thống.

#### 5.2.1.5 Bước 5 – Hoạch định chiến lược cân đối nguồn cung và phát triển nhà bán hàng [main.tex:L1571]

Bước phân tích cuối cùng tại Trang 5 (Hình \ref{fig:pbi-page5-seller-kich-ban}) kết nối trực tiếp bài toán chọn ngành hàng ở Trang 3 với nút thắt hậu cần ở Trang 4 nhằm kiến tạo giải pháp cân đối mạng lưới nhà bán hàng tại São Paulo.

[FIGURE | line: main.tex:L1575-L1580 | label: fig:pbi-page5-seller-kich-ban | file: assets/ch5-powerBI-2.pdf (page=5) | caption: Phân tích chênh lệch cung – cầu và cơ cấu mạng lưới người bán tại São Paulo (Quý 1/2018)]

- **Phát hiện nghịch lý lệch pha cung – cầu ngành Phụ kiện máy tính:** Tại bang São Paulo, dù mật độ nguồn cung chung đạt $96\text{ người bán}/1.000\text{ khách hàng}$, tỷ lệ giao liên vùng ở mức $15{,}5\%$ và thời gian giao thực tế trung bình $\overline{D}_{\text{act}} = 10{,}5\text{ ngày}$ (so với $20{,}5\text{ ngày}$ cam kết), ma trận nhiệt độ lệch cung – cầu ($\Delta_r^{\text{SD}}$) theo vùng $\times$ ngành hàng lại bộc lộ một khoảng trống cấu trúc nghiêm trọng. Trong khi vùng *Sudeste* đang ở trạng thái dư cung nội vùng đối với $11/12$ ngành hàng hàng đầu (biên độ từ $+17\%$ đến $+50\%$), duy nhất ngành Phụ kiện máy tính rơi vào trạng thái thiếu cung nội vùng rõ rệt ($\Delta_r^{\text{SD}} = -24\%$), buộc nhu cầu khổng lồ tại São Paulo phải nhập hàng luân chuyển từ các vùng khác (chủ yếu từ vùng *Sul* có mức dư cung $+131\%$ và một phần từ *Nordeste* với $+11\%$). Như vậy, việc chủ động thu hút các nhà bán hàng ngành Phụ kiện máy tính đặt kho ngay tại São Paulo trở thành đòn bẩy trực tiếp giải quyết đồng thời hai điểm nghẽn: cắt giảm đáng kể tỷ trọng cước phí vận chuyển $F_{\text{ratio}}$ ($11\%$) và rút ngắn cự ly giao nhận để kiềm chế tỷ lệ giao trễ $R_{\text{late}}$.
- **Cơ cấu tập trung quy mô và độ bền vững theo thế hệ đối tác:** Biểu đồ cột cụm tại São Paulo cho thấy sự bất đối xứng rõ rệt giữa số lượng đối tác và quy mô đóng góp: ba tầng quy mô siêu nhỏ ($17{,}6\%$ người bán, $2{,}4\%$ $\text{GMV}_t$), nhỏ ($36{,}6\%$ người bán, $12{,}7\%$ $\text{GMV}_t$) và vừa ($33{,}1\%$ người bán, $29{,}9\%$ $\text{GMV}_t$) chiếm tới $87{,}3\%$ tổng số nhà bán hàng; trong khi nhóm quy mô lớn ($10{,}9\%$ người bán, $35{,}5\%$ $\text{GMV}_t$) và nhóm chiến lược ($1{,}8\%$ người bán, $19{,}5\%$ $\text{GMV}_t$) chỉ chiếm $12{,}7\%$ số lượng nhưng tạo ra tới $55{,}0\%$ tổng $\text{GMV}_t$. Xét về độ bền vững qua biểu đồ miền xếp chồng theo thế hệ (*cohort*), nhóm nhà bán hàng gia nhập sàn từ Quý 1/2017 nổi bật với khả năng duy trì doanh thu lớn và ổn định qua hầu hết các tháng, xứng đáng được đưa vào nhóm đối tác nòng cốt cần chính sách duy trì riêng.
- **Tính đồng đều về chất lượng vận hành giữa các tầng quy mô:** Biểu đồ phân tán bong bóng theo tỷ lệ giao đúng hạn và điểm đánh giá trung bình $\overline{S}_{\text{rev}}$ ghi nhận một đặc điểm vận hành rất tích cực: chất lượng thực thi đơn hàng gần như đồng đều giữa các tầng quy mô nhà bán hàng, trong đó số đông nhà bán nhỏ và vừa vẫn hội tụ tại vùng vận hành tốt. Phát hiện này củng cố niềm tin chiến lược cho Ban giám đốc rằng việc mở rộng thu hút nhóm nhà bán hàng vừa và nhỏ địa phương tại São Paulo để lấp đầy thiếu hụt nguồn cung ngành Phụ kiện máy tính sẽ không làm suy giảm tiêu chuẩn trải nghiệm chung của toàn sàn.

#### 5.2.1.6 Tổng hợp quyết định chiến lược cho quý kế tiếp [main.tex:L1588]

Kết thúc phiên họp Quý 1/2018, toàn bộ các phát hiện liên kết xuyên suốt năm trang báo cáo được Ban giám đốc chuẩn hóa thành ma trận quyết định phân bổ nguồn lực theo bốn trục hành động ưu tiên tại Bảng \ref{tab:exec-decision-matrix}, làm cơ sở triển khai cho các phòng ban chức năng và đánh giá lại trong kỳ họp quý kế tiếp.

[TABLE | line: main.tex:L1592-L1619 | type: table | label: tab:exec-decision-matrix | caption: Tổng hợp phát hiện cốt lõi và quyết định phân bổ nguồn lực của Ban giám đốc sau phiên họp Quý 1/2018]

| **Trục quyết định** | **Phát hiện cốt lõi từ hệ thống BI** | **Quyết định phân bổ nguồn lực và hành động ưu tiên** |
|---|---|---|
| Địa bàn <br> (**RQ1**, **RQ2**) | $\text{GMV}_t$ toàn sàn ổn định quanh $1\text{ triệu }\text{BRL}/\text{tháng}$ ($G_{\text{YoY}} = +282{,}0\%$); vùng *Sudeste* chiếm trên $60\%$ $\text{GMV}_t$, trong đó bang São Paulo dẫn đầu quy mô ($1{,}21\text{ triệu }\text{BRL}$), mức thâm nhập $P_{r,t}$ cao và tăng trưởng $G_{\text{YoY}} = +323{,}2\%$. | Chấm dứt cơ chế phân bổ ngân sách dàn trải; tập trung tỷ trọng vốn đầu tư trọng tâm vào vùng *Sudeste* với hạt nhân là bang São Paulo nhằm củng cố thị phần dẫn đầu và tối ưu hiệu suất sinh lời trên mỗi đơn vị ngân sách. |
| Ngành hàng <br> (**RQ3**) | Tại São Paulo, ngành Phụ kiện máy tính (`computers_accessories`) dẫn đầu $\text{GMV}_t$ thuộc nhóm *Ngôi sao*, $\overline{S}_{\text{rev}}$ tích cực, $R_{\text{loss}}$ thấp, $F_{\text{ratio}} = 11\%$ và nhu cầu tập trung ở tầng giá thấp/vừa; ngành Mẹ và Bé (*Baby*) tuy là *Ngôi sao* nhưng $R_{\text{loss}}$ rất cao (trên $2\%$). | Ưu tiên ngân sách khuyến mãi và hiển thị cho ngành Phụ kiện máy tính ở phân khúc giá thấp và tầm trung (dưới $200\text{ BRL}$); đồng thời tạm dừng mở rộng kích cầu đối với ngành Mẹ và Bé để rà soát tồn kho, nguồn hàng và nguyên nhân hủy đơn. |
| Khách hàng & Hậu cần <br> (**RQ4**) | Tệp khách phụ thuộc lớn vào *Khách mới* ($38{,}8\%$ KH), nhóm trung thành/VIP rất thấp ($3{,}0\%$ KH); $75{,}93\%$ thanh toán qua thẻ tín dụng; cao điểm đặt mua vào giờ trưa và đầu chiều các ngày thứ Hai – thứ Sáu; chu kỳ mua lại $1\text{--}3\text{ tháng}$ ($\text{RPR}_{90}$); trả góp ngắn $1\text{--}3\text{ kỳ}$. Tỷ lệ giao trễ $R_{\text{late}}$ tháng 3 tăng gần gấp $3$ lần tháng 1, tương quan chặt với $R_{\text{neg}}$ và kéo giảm $\overline{S}_{\text{rev}}$. | Thiết kế chương trình chuyển đổi giữ chân tập trung vào ưu đãi thẻ tín dụng (trả góp $1\text{--}3\text{ kỳ}$), phát sóng chiến dịch vào khung giờ trưa – đầu chiều các ngày trong tuần và tự động tái tiếp thị trong cửa sổ $30\text{--}90\text{ ngày}$. Khẩn trương rà soát năng lực đối tác giao vận để khống chế đà tăng $R_{\text{late}}$. |
| Nguồn cung người bán <br> (**RQ5**) | Vùng *Sudeste* thiếu cung nội vùng nghiêm trọng duy nhất ở ngành Phụ kiện máy tính ($\Delta_r^{\text{SD}} = -24\%$), phải nhập từ vùng khác (*Sul*: $+131\%$). Nhóm người bán lớn và chiến lược chỉ chiếm $12{,}7\%$ số lượng nhưng tạo $55{,}0\%$ $\text{GMV}_t$; thế hệ gia nhập Quý 1/2017 duy trì doanh thu bền vững; chất lượng vận hành đồng đều giữa các tầng quy mô. | Triển khai chính sách ưu đãi phí sàn để thu hút các nhà bán hàng vừa và nhỏ địa phương kinh doanh Phụ kiện máy tính đặt kho tại São Paulo nhằm giảm trực tiếp $F_{\text{ratio}}$ và $R_{\text{late}}$; đồng thời áp dụng cơ chế chăm sóc đặc biệt nhằm giữ chân nhóm đối tác lớn, chiến lược và thế hệ gia nhập Quý 1/2017. |

### 5.2.2 Phân hệ Quản trị Vận hành Gian hàng [main.tex:L1622]

Doanh thu tăng trưởng mạnh không đồng nghĩa với hoạt động kinh doanh thành công nếu chất lượng vận hành và mức độ hài lòng của khách hàng không được đảm bảo. Kịch bản sử dụng Dashboard nhằm đánh giá hiệu quả của hoạt động thúc đẩy bán hàng trên các phương diện doanh thu, vận hành, trải nghiệm khách hàng và khả năng tăng trưởng bền vững.

**Thông tin kịch bản:**
- **Đối tượng sử dụng:** Seller – người quản lý cửa hàng.
- **Cửa hàng phân tích:** `4a3ca9315b744ce9f8e9374361493884`, kinh doanh chủ yếu các sản phẩm thuộc danh mục `cama_mesa_banho` (giường ngủ, bàn ăn và phòng tắm).
- **Thời gian phân tích:** Tháng 11/2017, tập trung vào ngày Black Friday 24/11/2017 và các tháng tiếp theo.
- **Tình huống:** Cửa hàng ghi nhận doanh thu tăng đột biến trong dịp Black Friday. Giả định đây là kết quả của hoạt động thúc đẩy bán hàng, người quản lý sử dụng Dashboard để đánh giá mức độ thành công, xác định những vấn đề phát sinh và khả năng duy trì tăng trưởng sau sự kiện.

#### 5.2.2.1 Bước 1: Phát hiện biến động doanh thu bất thường [main.tex:L1634]

Truy cập trang Tổng quan doanh thu, quan sát biểu đồ doanh thu theo tháng trong năm 2017 và 2018, sau đó lọc dữ liệu tháng 11/2017 để phân tích doanh thu theo ngày.

[FIGURE | line: main.tex:L1638-L1643 | label: fig:seller-case-step-1 | file: assets/Buoc_1.png | caption: Phát hiện biến động doanh thu bất thường]

Kết quả cho thấy tháng 11/2017 đạt doanh thu khoảng $27.000\text{ BRL}$, cao nhất năm 2017. Trong đó, ngày 24/11 xuất hiện đỉnh doanh thu gần $6.000\text{ BRL}$, trùng với dịp Black Friday.

Sự tăng trưởng doanh thu tháng 11 tập trung đáng kể vào ngày Black Friday thay vì tăng trưởng đồng đều trong cả tháng.

#### 5.2.2.2 Bước 2: Đánh giá kết quả kinh doanh ngày Black Friday [main.tex:L1649]

Truy cập trang Tình hình kinh doanh ngày, lựa chọn ngày 24/11/2017 và quan sát các KPI cùng mức biến động so với ngày trước.

[FIGURE | line: main.tex:L1653-L1658 | label: fig:seller-case-step-2 | file: assets/Buoc_2.png | caption: Đánh giá kết quả kinh doanh ngày Black Friday]

[TABLE | line: main.tex:L1660-L1680 | type: table | label: tab:black-friday-daily-kpis | caption: Kết quả kinh doanh ngày Black Friday so với ngày trước]

| **Chỉ tiêu** | **Kết quả** | **So với ngày trước** |
|---|---|---|
| Doanh thu | $5.925\text{ BRL}$ | $+369\%$ |
| Số đơn hàng | 37 | $+236{,}4\%$ |
| Số sản phẩm bán ra | 46 | $+283{,}3\%$ |
| Số khách hàng | 37 | $+236{,}4\%$ |
| Giá trị trung bình mỗi đơn | $160\text{ BRL}$ | $+39{,}4\%$ |

Doanh thu trong ngày chiếm $21{,}77\%$ tổng doanh thu tháng 11. Tuy nhiên, điểm đánh giá trung bình chỉ đạt $2{,}53/5$.

Hoạt động thúc đẩy bán hàng đạt kết quả tích cực về doanh thu và sản lượng nhưng mức độ hài lòng của khách hàng tương đối thấp.

#### 5.2.2.3 Bước 3: Xác định danh mục và sản phẩm đóng góp doanh thu [main.tex:L1686]

Tại trang Tổng quan doanh thu và trang Tình hình kinh doanh ngày, quan sát biểu đồ doanh thu theo danh mục và bảng thống kê sản phẩm.

[FIGURE | line: main.tex:L1690-L1695 | label: fig:seller-case-step-3 | file: assets/Buoc_3.png | caption: Xác định danh mục và sản phẩm đóng góp doanh thu]

[TABLE | line: main.tex:L1697-L1713 | type: table | label: tab:black-friday-category-sales | caption: Doanh thu và số lượng bán theo danh mục trong ngày Black Friday]

| **Danh mục** | **Doanh thu (BRL)** | **Số lượng bán** |
|---|---|---|
| `cama_mesa_banho` | 4.717,15 | 33 |
| `home_confort` | 830,20 | 9 |
| `moveis_decoracao` | 377,70 | 4 |

Danh mục `cama_mesa_banho` đóng góp $79{,}6\%$ doanh thu trong ngày. Sản phẩm nổi bật có mã `99a4788cb24856965c36a24e339b6058`, đạt doanh thu $1.078{,}80\text{ BRL}$ với 12 sản phẩm bán ra.

Sự tăng trưởng doanh thu chủ yếu đến từ nhóm sản phẩm vốn là thế mạnh của cửa hàng.

#### 5.2.2.4 Bước 4: Phân tích khách hàng, thị trường và thời điểm mua hàng [main.tex:L1719]

Truy cập trang Khách hàng và địa lý kết hợp với trang Tình hình kinh doanh ngày, quan sát biểu đồ khách hàng mua lần đầu và mua lại, doanh thu theo khu vực và số đơn hàng theo giờ.

[FIGURE | line: main.tex:L1723-L1728 | label: fig:seller-case-step-4 | file: assets/Buoc_4.png | caption: Phân tích khách hàng, thị trường và thời điểm mua hàng]

Kết quả ghi nhận $100\%$ khách hàng được phân loại là khách mua lần đầu trong phạm vi dữ liệu phân tích. São Paulo (SP) dẫn đầu với 15 khách hàng và doanh thu khoảng $2.800\text{ BRL}$, tiếp theo là Minas Gerais (MG) với 6 khách hàng và doanh thu khoảng $1.200\text{ BRL}$. Khung giờ cao điểm là 19:00–20:00 với 4 đơn hàng.

Black Friday thu hút được nhiều khách hàng mới, tập trung chủ yếu tại SP và MG. Đây là những thị trường cần ưu tiên duy trì chất lượng phục vụ.

#### 5.2.2.5 Bước 5: Đánh giá hiệu quả vận hành và giao nhận [main.tex:L1734]

Truy cập trang Đơn hàng và vận hành, lọc ngày 24/11/2017, quan sát các KPI giao nhận, biểu đồ trạng thái đơn hàng và biểu đồ thời gian giao trễ theo khu vực, danh mục sản phẩm.

[FIGURE | line: main.tex:L1738-L1743 | label: fig:seller-case-step-5 | file: assets/Buoc_5.png | caption: Đánh giá hiệu quả vận hành và giao nhận]

Kết quả ghi nhận 37 đơn giao thành công, trong đó có 12 đơn giao trễ, chiếm $32{,}4\%$. Thời gian giao hàng trung bình đạt 20,51 ngày.

[TABLE | line: main.tex:L1747-L1766 | type: table | label: tab:black-friday-delays | caption: Thời gian giao trễ trung bình theo bang và danh mục sản phẩm]

| **Đối tượng phân tích** | **Số ngày giao trễ trung bình** |
|---|---|
| Bang PR | 16 ngày |
| Bang RS | 13 ngày |
| Bang SC | 11 ngày |
| Bang SP | 10 ngày |
| Bang RJ | 6,7 ngày |
| Bang MG | 2 ngày |
| Danh mục `home_confort` | 19 ngày |
| Danh mục `cama_mesa_banho` | 8,55 ngày |

Chất lượng giao nhận chưa tương xứng với kết quả bán hàng. Tình trạng giao trễ xuất hiện tại nhiều khu vực và tập trung vào các danh mục đóng góp doanh thu lớn, cho thấy nguy cơ quá tải trong hoạt động vận hành.

#### 5.2.2.6 Bước 6: Phân tích mức độ hài lòng của khách hàng [main.tex:L1770]

Tại trang Đơn hàng và vận hành, quan sát các KPI đánh giá, biểu đồ phân bố điểm đánh giá, biểu đồ đánh giá theo khu vực, danh mục và bảng phản hồi tiêu cực.

[FIGURE | line: main.tex:L1774-L1781 | label: fig:seller-case-step-6 | file: assets/Buoc_6.1.png; assets/Buoc_6.2.png | caption: Phân tích mức độ hài lòng của khách hàng]

Trong 30 đơn được đánh giá, điểm trung bình chỉ đạt $2{,}53/5$ và tỷ lệ đánh giá 1–2 sao chiếm $53{,}3\%$. Các phản hồi tiêu cực tập trung đáng kể tại SP, PR và danh mục `cama_mesa_banho`. Ngược lại, danh mục `moveis_decoracao` chỉ ghi nhận đánh giá 5 sao và không có đơn giao trễ trong tập dữ liệu phân tích.

Đối chiếu nội dung phản hồi với thông tin đơn hàng cho thấy khách hàng không chỉ phàn nàn về thời gian giao nhận mà còn về chất lượng sản phẩm và mức độ đáp ứng kỳ vọng.

**Nhận định:** Cửa hàng cần cải thiện đồng thời chất lượng giao nhận, chất lượng sản phẩm và trải nghiệm sau mua, đặc biệt đối với nhóm sản phẩm chủ lực.

#### 5.2.2.7 Bước 7: Đánh giá khả năng duy trì tăng trưởng sau Black Friday [main.tex:L1789]

Quay lại trang Tổng quan doanh thu và trang Tình hình kinh doanh tháng, quan sát diễn biến doanh thu trong những tháng tiếp theo.

Kết quả cho thấy doanh thu giảm sau tháng 11/2017 và dần trở về mức thông thường, không ghi nhận xu hướng tăng trưởng bền vững rõ rệt.

Sự bùng nổ doanh thu trong dịp Black Friday mang tính ngắn hạn, chưa tạo được bước chuyển biến đáng kể trong hoạt động kinh doanh lâu dài.

# Chương 6. Đánh giá và Kết luận [main.tex:L1803]

# Tài liệu tham khảo [main.tex:L1817]

[1] `kimball2013` — R. Kimball and M. Ross, *The Data Warehouse Toolkit: The Definitive Guide to Dimensional Modeling*, 3rd ed. Indianapolis, IN, USA: Wiley, 2013.

[2] `dama2017` — DAMA International, *DAMA-DMBOK: Data Management Body of Knowledge*, 2nd ed. Basking Ridge, NJ, USA: Technics Publications, 2017.

[3] `codd1972` — E. F. Codd, “Further normalization of the data base relational model,” in *Data Base Systems*, R. Rustin, Ed. Englewood Cliffs, NJ, USA: Prentice-Hall, 1972, pp. 33–64.

[4] `armbrust2021` — M. Armbrust, A. Ghodsi, R. Xin, and M. Zaharia, “Lakehouse: A new generation of open platforms that unify data warehousing and advanced analytics,” in *Proc. 11th Conf. Innovative Data Systems Research (CIDR)*, Jan. 2021.

[5] `kleppmann2017` — M. Kleppmann, *Designing Data-Intensive Applications: The Big Ideas Behind Reliable, Scalable, and Maintainable Systems*. Sebastopol, CA, USA: O'Reilly Media, 2017.

[6] `cleveland1984` — W. S. Cleveland and R. McGill, “Graphical perception: Theory, experimentation, and application to the development of graphical methods,” *J. Amer. Statist. Assoc.*, vol. 79, no. 387, pp. 531–554, Sep. 1984.

[7] `knaflic2015` — C. Nussbaumer Knaflic, *Storytelling with Data: A Data Visualization Guide for Business Professionals*. Hoboken, NJ, USA: Wiley, 2015.

[8] `hughes2012` — A. M. Hughes, *Strategic Database Marketing: The Masterplan for Starting and Managing a Profitable, Customer-Based Marketing Program*, 4th ed. New York, NY, USA: McGraw-Hill, 2012.

[9] `olist2018` — Olist and A. Sionek, “Brazilian E-Commerce Public Dataset by Olist,” Kaggle, 2018. [Online]. Available: <https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce>. [Accessed: Nov. 29, 2026].

[10] `ibge2018` — Instituto Brasileiro de Geografia e Estatística (IBGE), “Estimativas da População Residente no Brasil e Unidades da Federação com Data de Referência em 1<sup>o</sup> de Julho de 2018,” Rio de Janeiro, Brazil, 2018. [Online]. Available: <https://www.ibge.gov.br/>. [Accessed: Nov. 29, 2026].

[11] `iceberg15` — The Apache Software Foundation, “Apache Iceberg Documentation, Version 1.5.0,” 2024. [Online]. Available: <https://iceberg.apache.org/docs/1.5.0/>. [Accessed: Nov. 29, 2026].

[12] `spark35` — The Apache Software Foundation, “Apache Spark 3.5.3 Documentation,” 2024. [Online]. Available: <https://spark.apache.org/docs/3.5.3/>. [Accessed: Nov. 29, 2026].

[13] `airflow210` — The Apache Software Foundation, “Apache Airflow 2.10.5 Documentation,” 2025. [Online]. Available: <https://airflow.apache.org/docs/apache-airflow/2.10.5/>. [Accessed: Nov. 29, 2026].

[14] `clickhouse24` — ClickHouse, Inc., “ClickHouse Documentation: MergeTree Engine, s3 Table Function, and EXCHANGE TABLES Statement (v24.3),” 2024. [Online]. Available: <https://clickhouse.com/docs>. [Accessed: Nov. 29, 2026].

[15] `trino440` — Trino Software Foundation, “Trino 440 Documentation: Iceberg Connector,” 2024. [Online]. Available: <https://trino.io/docs/440/>. [Accessed: Nov. 29, 2026].

[16] `powerbi_pbip` — Microsoft Corporation, “Power BI Desktop Projects (PBIP), Tabular Model Definition Language (TMDL), and DAX Reference,” Microsoft Learn, 2024. [Online]. Available: <https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-overview>. [Accessed: Nov. 29, 2026].
