# Bàn giao: demo luồng end-to-end

Mọi thao tác nằm trong `demo.sh` ở gốc repo. Máy chỉ cần **Docker** và **git**, không cần cài Python.

```
simulator → OLTP (MySQL) → Airflow → Landing (MinIO) → Bronze → Silver → Gold (Spark/Iceberg) → ClickHouse → Streamlit / Power BI
```

## 1. Máy cần gì

| | Yêu cầu |
|---|---|
| Docker | Docker Desktop, OrbStack hoặc Docker Engine có `docker compose` |
| RAM cho Docker | tối thiểu 6 GB (dưới 8 GB script tự hạ bộ nhớ Spark), thoải mái từ 8 GB |
| Đĩa trống | khoảng 20 GB cho lần đầu |
| Mạng | cần cho lần đầu (tải image, thư viện) |
| Hệ điều hành | đã chạy trên macOS (Apple Silicon, 8 GB). Linux và Windows (chạy trong **Git Bash**) **chưa được thử** |

Cổng phải trống: `3307`, `5433`, `7077`, `8080`, `8084`, `8123`, `8181`, `8502`, `9000`, `9001`, `9100`, `9101`, `9200`.

- 8502 bận: đổi `DEMO_DASHBOARD_PORT` trong `demo.conf`.
- 3307 bận: chạy `prepare` một lần cho script tạo `hosting_server/.env`, sửa `OLTP_PORT` trong đó rồi chạy lại.

## 2. Chạy lần đầu

```bash
git clone <repo> && cd <repo>   # clone đầy đủ, không dùng --depth: CSV gốc được lấy lại từ lịch sử git
git checkout demo
./demo.sh prepare --fresh       # gõ "yes"; XOÁ dữ liệu Olist cũ trong Docker nếu có
```

`prepare` tự làm mọi việc: lấy CSV, tạo hai file `.env` (mật khẩu ngẫu nhiên), dựng container, chạy pipeline cho từng
mốc trong `demo.conf`, chụp kết quả, rồi đưa hệ thống về mốc đầu. Lỗi giữa chừng thì chạy `./demo.sh prepare`
(**không** `--fresh`) để làm tiếp. Đừng để máy ngủ (macOS: `caffeinate -i ./demo.sh prepare --fresh`).

Đăng nhập Airflow: `AIRFLOW_ADMIN_USER` / `AIRFLOW_ADMIN_PASSWORD` trong `hosting_server/.env`.

## 3. Lệnh

| Lệnh | Tác dụng |
|---|---|
| `./demo.sh prepare [--fresh]` | chuẩn bị (xem trên) |
| `./demo.sh up` | bật lại sau khi tắt máy: ClickHouse, Streamlit, Airflow, MySQL |
| `./demo.sh e2e` | **chạy thật** cả pipeline cho mốc kế |
| `./demo.sh next` | đưa kết quả tính sẵn của mốc kế lên dashboard trong vài giây, rồi simulator phát dữ liệu vào OLTP |
| `./demo.sh reset` | đưa OLTP, Landing, Iceberg và ClickHouse về mốc đầu |
| `./demo.sh status` | đang ở mốc nào |
| `./demo.sh stop` | tắt container, giữ dữ liệu |

- Streamlit: http://localhost:8502 (trang đang mở **tự cập nhật** khi ClickHouse có dữ liệu mới).
- Airflow: http://localhost:8080.

### Thời gian đo được
Trên MacBook 8 GB, Docker 6 GB, không chạy app nặng khác; máy khác sẽ khác.

| Việc | Thời gian |
|---|---|
| `prepare --fresh` với 2 mốc (image đã tải sẵn) | khoảng 25 phút |
| `e2e` | khoảng 10 phút |
| `next` | khoảng 8 giây |
| `reset` | khoảng 45 giây |

Lần đầu trên máy mới còn thêm thời gian tải và build image. Số liệu `e2e` tính ra trùng khớp với bản tính sẵn:
98.059 đơn, 95.105 đã giao, GMV hợp lệ 15.526.006.

## 4. Kịch bản demo trước thầy

**Trước giờ demo**
1. `./demo.sh up`, rồi `./demo.sh status` để chắc đang ở mốc đầu (nếu không: `./demo.sh reset`).
2. Mở sẵn Streamlit, Airflow (đã đăng nhập) và Power BI.

**Trong buổi demo**
1. Cho xem dashboard ở mốc đầu.
2. Chạy `./demo.sh e2e` (khoảng 10 phút). Trên Airflow mở DAG `ingest_oltp_to_landing`, rồi `etl_lakehouse_medallion` (tab Graph).
3. Trình bày kiến trúc trong lúc các tầng chuyển xanh.
4. Chạy xong: Streamlit tự cập nhật; Power BI bấm **Refresh**.

**Không đủ thời gian:** dùng `./demo.sh next` thay cho bước 2–3. Khi đó phải nói đúng: dữ liệu được phát thật vào OLTP,
còn số trên dashboard là kết quả pipeline đã tính trước. Lịch sử chạy xem ở Airflow (run tên `demo__<mốc>__...`).

**Không làm lúc demo:** chạy `reset` khi `e2e` hoặc một DAG đang chạy; trigger tay DAG sau khi đã dùng `next`.

## 5. Cấu hình (`demo.conf`)

| Biến | Ý nghĩa |
|---|---|
| `DEMO_DATES` | các mốc ngày, tăng dần; mốc đầu là trạng thái ban đầu. Đổi thì chạy `prepare --fresh` |
| `DEMO_LIVE_DAGS` | `0` (mặc định): DAG pause. `1`: `up` bật đủ stack và unpause DAG |
| `DEMO_DASHBOARD_PORT` | cổng Streamlit |
| `FORECAST_ORIGIN` | tháng gốc dự báo |

Streamlit chỉ tính **đơn đã giao thành công**, nên đơn mới đặt sát mốc chưa hiện vào doanh thu.

Sau 31/08/2018 bộ Olist gần như hết dữ liệu (thêm khoảng 20 đơn), nên mốc mặc định làm dashboard thay đổi rất ít.
Muốn thấy rõ: `DEMO_DATES="2018-08-15 2018-08-20 2018-08-31"` rồi `prepare --fresh` (mỗi mốc thêm một lần chạy ETL).

Với `DEMO_LIVE_DAGS=1`, sau `next` các DAG theo lịch sẽ tính lại mốc mới bằng pipeline thật trong vòng khoảng một giờ.

## 6. Power BI

Chỉ có trên Windows và **chưa được thử** với bộ demo này (các bảng nguồn trong ClickHouse đã kiểm là có dữ liệu).

1. Mở `serving/olist-eda/powerbi/Olist Market Analysis.pbip`.
2. Stack chạy ở máy khác: **Transform data → Edit parameters**, đổi `ClickHouseUrl` thành `http://<IP máy chạy stack>:8123/`.
3. Bấm **Refresh** (Import mode, không tự cập nhật).

ClickHouse dùng mật khẩu mặc định, đừng để stack chạy trên mạng công cộng.

## 7. Script làm gì bên trong

- **Chụp mốc:** mọi bảng của `olist_gold`, `olist_gold_seller` được copy sang `demo_s<i>_*`; `next` nạp vào `<bảng>__new`
  rồi `EXCHANGE TABLES`.
- **Về mốc đầu:** 4 volume (MySQL, Landing, catalog Iceberg, MinIO lakehouse) được sao sang `<volume>_demo0` sau mốc
  đầu; `reset` chép ngược lại và đặt lại watermark `wm_sim__*`.
- **Tự cập nhật:** `demo.sh` chạy Streamlit với `AUTO_REFRESH_SECONDS=2`; không đặt biến này thì dashboard như cũ.

## 8. Lỗi thường gặp

| Hiện tượng | Cách xử lý |
|---|---|
| Task Spark `exit=137` | thiếu RAM: tăng RAM Docker, tắt app và container khác, chạy `./demo.sh prepare` |
| Log Spark lặp `Initial job has not accepted any resources` | worker rớt: `docker restart olist-spark-worker` |
| DAG không thành công | xem log task trên Airflow, sửa rồi `./demo.sh prepare` |
| `thiếu bản sao lưu mốc đầu` hoặc đổi `DEMO_DATES` | `./demo.sh prepare --fresh` |
| `port is already allocated` | tắt chương trình giữ cổng hoặc đổi cổng (mục 1) |
| `Docker chỉ được ... MB RAM` | tăng RAM Docker (OrbStack: `orb config set memory_mib 6144 && orb stop && orb start`) |
