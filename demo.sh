#!/usr/bin/env bash
# Demo "live" dữ liệu lên Power BI và Streamlit. Hướng dẫn: DEMO.md
#
#   ./demo.sh prepare [--fresh]   chạy pipeline thật cho từng mốc trong demo.conf và chụp kết quả ClickHouse
#   ./demo.sh up                  bật lại để demo (sau khi khởi động máy)
#   ./demo.sh next                đưa dữ liệu mốc kế lên dashboard ngay (kết quả tính sẵn)
#   ./demo.sh e2e                 chạy thật toàn luồng cho mốc kế (lâu, xem trên Airflow)
#   ./demo.sh reset               về mốc đầu
#   ./demo.sh status              đang ở mốc nào
#   ./demo.sh stop                tắt container, giữ dữ liệu
#
# Phải chạy được với bash 3.2 (macOS), Linux và Git Bash (Windows): host chỉ cần docker + git.
set -euo pipefail
export MSYS_NO_PATHCONV=1   # Git Bash không được đổi đường dẫn /opt/... truyền vào container

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
# Dùng đường dẫn tương đối ở mọi nơi: docker.exe không hiểu đường dẫn kiểu /c/Users/...
HOSTING=hosting_server
LAKE=olist-lakehouse/infrastructure
HOST_ENV="$HOSTING/.env"
LAKE_ENV="$LAKE/.env"
CSV_COMMIT=41f7e066   # commit cuối cùng còn 9 file CSV gốc
DASH_NAME=olist-demo-dashboard
DAGS="ingest_oltp_to_landing ingest_reference_snapshot etl_lakehouse_medallion"

# shellcheck source=demo.conf
. ./demo.conf
DASH_PORT="${DEMO_DASHBOARD_PORT:-8502}"
FORECAST_ORIGIN="${FORECAST_ORIGIN:-2018-08-31}"

log()  { printf '\n==> %s\n' "$*"; }
die()  { printf 'LỖI: %s\n' "$*" >&2; exit 1; }

hosting() { (cd "$HOSTING" && docker compose "$@"); }
lake()    { (cd "$LAKE" && docker compose "$@"); }
sim()     { hosting --profile sim run --rm -T -e PYTHONWARNINGS=ignore::FutureWarning simulator "$@"; }
simpy()   { local code="$1"; shift; sim python -c "$code" "$@"; }

# ------------------------------------------------------------------ .env
get_env() { { grep -E "^$2=" "$1" || true; } | head -n 1 | cut -d= -f2- | tr -d '\r'; }

set_env() {   # set_env FILE KEY VALUE
    awk -v k="$2" -v v="$3" 'BEGIN{p=k"="} index($0,p)==1{print p v; f=1; next} {print} END{if(!f) print p v}' \
        "$1" > "$1.tmp"
    mv "$1.tmp" "$1"
}

rand_hex()  { head -c 16 /dev/urandom | od -An -tx1 | LC_ALL=C tr -d ' \n'; }
rand_key()  { head -c 32 /dev/urandom | base64 | LC_ALL=C tr '+/' '-_' | LC_ALL=C tr -d '\r\n'; }

HOST_ENV_CREATED=0
ensure_env() {
    local k
    if [ ! -f "$HOST_ENV" ]; then
        cp "$HOSTING/.env.example" "$HOST_ENV"
        HOST_ENV_CREATED=1
        for k in MINIO_SECRET_KEY LAKE_READER_SECRET_KEY OLTP_ROOT_PASSWORD OLTP_SIM_PASSWORD OLTP_ETL_PASSWORD \
                 AIRFLOW_SECRET_KEY AIRFLOW_ADMIN_PASSWORD AIRFLOW_PG_PASSWORD; do
            set_env "$HOST_ENV" "$k" "$(rand_hex)"
        done
        set_env "$HOST_ENV" AIRFLOW_FERNET_KEY "$(rand_key)"   # phải đúng định dạng Fernet
        echo "Đã tạo $HOST_ENV (mật khẩu ngẫu nhiên, đăng nhập Airflow xem AIRFLOW_ADMIN_* trong file này)"
    fi
    for k in MINIO_SECRET_KEY LAKE_READER_SECRET_KEY AIRFLOW_FERNET_KEY AIRFLOW_PG_PASSWORD; do
        case "$(get_env "$HOST_ENV" "$k")" in
            ""|changeme) die "$HOST_ENV: $k chưa được đặt" ;;
        esac
    done
    [ -f "$LAKE_ENV" ] || cp "$LAKE/.env.example" "$LAKE_ENV"
    set_env "$LAKE_ENV" SOURCE_S3_ACCESS_KEY "$(get_env "$HOST_ENV" LAKE_READER_ACCESS_KEY)"
    set_env "$LAKE_ENV" SOURCE_S3_SECRET_KEY "$(get_env "$HOST_ENV" LAKE_READER_SECRET_KEY)"
}

# ------------------------------------------------------------------ kiểm tra
check_dates() {
    local prev="" d
    for d in $DEMO_DATES; do
        case "$d" in
            [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;;
            *) die "DEMO_DATES: '$d' không đúng dạng YYYY-MM-DD" ;;
        esac
        [[ -z "$prev" || "$prev" < "$d" ]] || die "DEMO_DATES phải tăng dần ($prev rồi đến $d)"
        prev="$d"
    done
    [ -n "$prev" ] || die "DEMO_DATES trống"
}

check_machine() {
    docker info >/dev/null 2>&1 || die "Docker chưa chạy"
    [ "${DEMO_SKIP_CHECKS:-0}" = 1 ] && return 0
    local mem free need=5
    mem="$(docker info --format '{{.MemTotal}}')"
    [ "$mem" -ge 5500000000 ] || die "Docker chỉ được $((mem / 1048576)) MB RAM, cần từ 6 GB \
(Docker Desktop > Settings > Resources). Bỏ qua kiểm tra: DEMO_SKIP_CHECKS=1"
    docker image inspect clickhouse/clickhouse-server:24.3 >/dev/null 2>&1 || need=15
    free="$(df -Pk . | awk 'NR==2 {print int($4 / 1048576)}')"
    [ "$free" -ge "$need" ] || die "Đĩa còn ${free} GB, cần ít nhất ${need} GB. Bỏ qua kiểm tra: DEMO_SKIP_CHECKS=1"
}

ensure_csv() {
    local f missing=0
    for f in olist_customers_dataset olist_geolocation_dataset olist_order_items_dataset \
             olist_order_payments_dataset olist_order_reviews_dataset olist_orders_dataset \
             olist_products_dataset olist_sellers_dataset product_category_name_translation; do
        [ -f "$HOSTING/Data/$f.csv" ] || missing=1
    done
    [ "$missing" = 0 ] && return 0
    log "Lấy lại CSV gốc từ git ($CSV_COMMIT)"
    git restore --source="$CSV_COMMIT" --worktree -- 'hosting_server/Data/*.csv' \
        || die "không lấy được CSV (clone thiếu lịch sử?). Tải bộ Olist trên Kaggle vào $HOSTING/Data/"
}

wait_healthy() {
    local c s i
    for c in "$@"; do
        i=0
        while :; do
            s="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}{{.State.Status}}{{end}}' \
                "$c" 2>/dev/null || echo missing)"
            case "$s" in healthy|running) break ;; esac
            i=$((i + 1))
            [ "$i" -lt 60 ] || die "$c chưa sẵn sàng (trạng thái $s). Xem: docker logs $c"
            sleep 5
        done
    done
}

# Docker dưới 8 GB: driver 2g + executor 2g của image dễ làm executor bị kill (exit 137), nên hạ xuống.
# Chỉ sửa trong container đang chạy, file trong repo giữ nguyên.
low_memory_spark() {
    [ "$(docker info --format '{{.MemTotal}}')" -lt 7500000000 ] || return 0
    log "Docker ít RAM: Spark driver 1g, executor 1536m"
    sed -e 's/^\(spark\.driver\.memory  *\).*/\11g/' -e 's/^\(spark\.executor\.memory  *\).*/\11536m/' \
        "$LAKE/spark/spark-defaults.conf" |
        docker exec -i -u root olist-spark-master sh -c 'cat > /opt/spark/conf/spark-defaults.conf'
}

# ------------------------------------------------------------------ ClickHouse
ch() {   # chạy SQL từ stdin, mật khẩu lấy từ biến môi trường của container
    docker exec -i olist-clickhouse clickhouse-client --multiquery
}
chq() { echo "$1" | ch; }

snap_done() { [ "$(chq "EXISTS TABLE demo_meta.snap_$1")" = 1 ]; }

serving_tables() {   # serving_tables DATABASE
    chq "SELECT name FROM system.tables WHERE database = '$1' AND engine LIKE '%MergeTree'
         AND NOT endsWith(name, '__new') ORDER BY name"
}

take_snapshot() {   # take_snapshot INDEX DATE
    local i="$1" sql="" db src t
    for db in gold seller; do
        src=olist_gold
        [ "$db" = seller ] && src=olist_gold_seller
        sql="$sql CREATE DATABASE IF NOT EXISTS demo_s${i}_$db;"
        for t in $(serving_tables "$src"); do
            sql="$sql DROP TABLE IF EXISTS demo_s${i}_$db.$t;
                 CREATE TABLE demo_s${i}_$db.$t AS $src.$t;
                 INSERT INTO demo_s${i}_$db.$t SELECT * FROM $src.$t;"
        done
    done
    # bảng đánh dấu tạo sau cùng: bản chụp dở dang không được tính là xong
    sql="$sql CREATE DATABASE IF NOT EXISTS demo_meta;
         CREATE TABLE demo_meta.snap_$i ENGINE = MergeTree ORDER BY tuple() AS SELECT '$2' AS d;"
    echo "$sql" | ch
}

restore_snapshot() {   # restore_snapshot INDEX
    local i="$1" load="" swap="" db dst t
    for db in gold seller; do
        dst=olist_gold
        [ "$db" = seller ] && dst=olist_gold_seller
        for t in $(serving_tables "demo_s${i}_$db"); do
            load="$load CREATE OR REPLACE TABLE $dst.${t}__new AS demo_s${i}_$db.$t;
                  INSERT INTO $dst.${t}__new SELECT * FROM demo_s${i}_$db.$t;"
            swap="$swap EXCHANGE TABLES $dst.${t}__new AND $dst.$t;"
        done
    done
    [ -n "$swap" ] || die "bản chụp $i trống"
    # nạp hết rồi mới tráo, để hai dashboard lệch nhau trong thời gian ngắn nhất
    echo "$load $swap
          CREATE DATABASE IF NOT EXISTS demo_meta;
          CREATE OR REPLACE TABLE demo_meta.current ENGINE = MergeTree ORDER BY tuple() AS SELECT toUInt8($i) AS i;" | ch
}

current_index() { chq "SELECT i FROM demo_meta.current"; }

summary() {
    chq "SELECT concat('  đơn hàng: ', toString(count()),
                       ' | đã giao: ', toString(countIf(order_status = 'delivered')),
                       ' | GMV hợp lệ: ', toString(toUInt64(sumIf(order_gmv, is_valid = 1))),
                       ' | ngày đặt mới nhất: ', toString(max(purchase_date)))
         FROM olist_gold.fact_order_summary FORMAT TSVRaw"
}

# ------------------------------------------------------------------ trạng thái mốc đầu (OLTP, Landing, Iceberg)
# Các volume này được sao lưu sau mốc đầu và khôi phục khi prepare xong / khi reset.
STATE_VOLUMES="olist_oltp_data olist_minio_data olist-lakehouse-postgres-data olist-lakehouse-minio-data"
STATE_VARS="wm_sim__customers wm_sim__orders wm_sim__order_items wm_sim__order_payments wm_sim__order_reviews lakehouse__last_manifest_batch"

state_saved() { [ "$(chq "EXISTS TABLE demo_meta.state0")" = 1 ]; }

copy_volume() {   # copy_volume FROM TO
    docker volume create "$2" >/dev/null
    docker run --rm -v "$1:/from:ro" -v "$2:/to" python:3.11-slim sh -c 'find /to -mindepth 1 -delete && cp -a /from/. /to/'
}

stop_state_services() {   # không được có tiến trình ghi vào volume lúc sao chép
    hosting stop airflow-scheduler oltp-mysql minio
    lake stop spark-worker spark-master iceberg-rest catalog-postgres minio
}

save_state0() {
    local k v sql="" vol
    log "Sao lưu OLTP, Landing và Iceberg ở mốc đầu"
    for k in $STATE_VARS; do
        v="$(airflow_cli variables get "$k" 2>/dev/null | tail -n 1 | tr -d '\r')"
        [ -n "$v" ] || die "thiếu Airflow Variable $k"
        sql="$sql INSERT INTO demo_meta.vars VALUES ('$k', '$v');"
    done
    echo "CREATE OR REPLACE TABLE demo_meta.vars (k String, v String) ENGINE = MergeTree ORDER BY k; $sql" | ch
    stop_state_services
    for vol in $STATE_VOLUMES; do copy_volume "$vol" "${vol}_demo0"; done
    chq "CREATE OR REPLACE TABLE demo_meta.state0 ENGINE = MergeTree ORDER BY tuple() AS SELECT 1 AS ok"
    start_pipeline
}

restore_state0() {   # đưa OLTP, Landing, Iceberg và watermark Airflow về mốc đầu
    local k vol
    state_saved || die "chưa có bản sao lưu mốc đầu, chạy ./demo.sh prepare"
    log "Khôi phục OLTP, Landing và Iceberg về mốc đầu"
    hosting up -d airflow-scheduler
    pause_all
    stop_state_services
    for vol in $STATE_VOLUMES; do copy_volume "${vol}_demo0" "$vol"; done
    hosting up -d oltp-mysql airflow-webserver airflow-scheduler
    wait_healthy oltp-mysql
    for k in $STATE_VARS; do
        airflow_cli variables set "$k" "$(chq "SELECT v FROM demo_meta.vars WHERE k = '$k'")" >/dev/null
    done
}

start_pipeline() {   # mọi container cần để DAG chạy được
    hosting up -d
    lake up -d catalog-postgres minio minio-init iceberg-rest spark-master spark-worker clickhouse
    lake restart spark-worker   # worker rớt khỏi master (máy ngủ, quá tải) không tự đăng ký lại, job sẽ chờ mãi
    wait_healthy oltp-mysql minio olist-iceberg-rest olist-spark-master olist-spark-worker olist-clickhouse
    low_memory_spark
    wait_airflow
}

# ------------------------------------------------------------------ Airflow
airflow_cli() { hosting exec -T airflow-scheduler airflow "$@"; }

wait_airflow() {
    simpy '
import sys, time
from airflow_api import AirflowClient, AirflowError
c, last = AirflowClient(), None
for _ in range(120):
    try:
        codes = [c._call("GET", "/dags/" + d)[0] for d in sys.argv[1:]]
        last = codes
        if all(x == 200 for x in codes):
            raise SystemExit(0)
    except (AirflowError, OSError) as e:
        last = e
    time.sleep(5)
raise SystemExit("Airflow chua san sang: %s" % last)
' $DAGS
}

# Run theo lịch của ETL chỉ chạy khi có manifest mới hơn Variable này; run trigger tay thì luôn chạy đầy đủ.
mark_landing_processed() {
    local manifest
    manifest="$(hosting exec -T airflow-scheduler python -c \
        'from lakehouse_runner import latest_landing_manifest as f; print(f() or "")' 2>/dev/null | tail -n 1 | tr -d '\r')"
    case "$manifest" in
        */manifest.json) airflow_cli variables set lakehouse__last_manifest_batch "$manifest" >/dev/null ;;
        *) die "không đọc được manifest Landing mới nhất" ;;
    esac
}

# Unpause -> trigger -> chờ run của mình và mọi run theo lịch xong -> pause lại,
# để không có run theo lịch nào ghi đè ClickHouse lúc đang chụp hoặc lúc demo.
run_dag() {   # run_dag DAG_ID RUN_ID
    log "Airflow: $1 ($2)"
    # unpause sinh thêm một run theo lịch; đánh dấu trước để nó bỏ qua, khỏi chạy ETL hai lần
    [ "$1" != etl_lakehouse_medallion ] || mark_landing_processed
    airflow_cli dags unpause "$1" >/dev/null
    simpy '
import sys, time
from airflow_api import AirflowClient, AirflowError
c = AirflowClient(timeout=120)
dag, run_id = sys.argv[1:3]
deadline = time.time() + 7200
while True:
    try:
        c.check_dag(dag)
        c.run(dag, run_id, poll=5, timeout=7200)   # cùng run_id nên gọi lại không tạo run mới
        while True:
            code, body = c._call("GET", "/dags/%s/dagRuns?state=running&state=queued" % dag)
            if code != 200 or not body["dag_runs"]:
                break
            time.sleep(5)
        break
    except (OSError, AirflowError) as e:
        # máy đang tải nặng thì webserver trả lời chậm: thử lại, chỉ dừng khi run thật sự lỗi
        transient = isinstance(e, OSError) or "cannot reach" in str(e)
        if not transient or time.time() > deadline:
            raise
        print("Airflow chưa trả lời, thử lại:", e, flush=True)
        time.sleep(10)
' "$1" "$2" || { airflow_cli dags pause "$1" >/dev/null || true
                  die "DAG $1 không thành công. Xem log ở http://localhost:8080"; }
    airflow_cli dags pause "$1" >/dev/null
}

pause_all() { local d; for d in $DAGS reconcile_landing; do airflow_cli dags pause "$d" >/dev/null; done; }

# ------------------------------------------------------------------ simulator
virtual_ts() {
    simpy '
import db
with db.connect() as conn, conn.cursor() as cur:
    cur.execute("SELECT virtual_ts FROM sim_state WHERE id = 1")
    row = cur.fetchone()
print(row[0].strftime("%Y-%m-%dT%H:%M:%S") if row else "none")
' | tr -d '\r'
}

date_plan() {   # date_plan D -> "<D+1>T00:00:00 <gốc dự báo>"
    simpy '
import sys, datetime as dt
d, cap = (dt.date.fromisoformat(x) for x in sys.argv[1:3])
nxt = d + dt.timedelta(days=1)
month_end = nxt.replace(day=1) - dt.timedelta(days=1)
print(nxt.isoformat() + "T00:00:00", min(month_end, cap).isoformat())
' "$1" "$FORECAST_ORIGIN" | tr -d '\r'
}

forecast() {   # DAG không có bước dự báo; Power BI cần bảng olist_gold.monthly_forecast
    log "Dự báo (gốc $1)"
    docker exec olist-spark-master /opt/spark/bin/spark-submit --master spark://spark-master:7077 \
        --deploy-mode client /opt/spark/olist_pipeline.py --stage forecast --layers-dir /opt/spark/layers \
        --forecast-max-origin "$1"
    docker exec olist-clickhouse bash -c \
        "clickhouse-client --multiquery < /opt/olist/clickhouse/forecast/init_forecast.sql &&
         clickhouse-client --multiquery < /opt/olist/clickhouse/forecast/load_forecast.sql"
}

# ------------------------------------------------------------------ dashboard
start_dashboard() {
    log "Streamlit"
    (cd serving/seller-dashboard && docker build -q -t "$DASH_NAME:local" . >/dev/null)
    docker rm -f "$DASH_NAME" >/dev/null 2>&1 || true
    CLICKHOUSE_PASSWORD="$(get_env "$LAKE_ENV" CLICKHOUSE_PASSWORD)" \
    docker run -d --name "$DASH_NAME" --network olist-lakehouse-network -p "$DASH_PORT:8501" \
        -e AUTO_REFRESH_SECONDS=2 -e CLICKHOUSE_HOST=clickhouse -e CLICKHOUSE_HTTP_PORT=8123 -e CLICKHOUSE_PASSWORD \
        "$DASH_NAME:local" >/dev/null
    echo "Streamlit: http://localhost:$DASH_PORT"
}

# Bật đủ stack để DAG chạy được thật, rồi unpause.
enable_dags() {
    local d
    log "DEMO_LIVE_DAGS=1: bật MySQL, MinIO, Spark và unpause DAG"
    start_pipeline
    # ClickHouse đang giữ một bản chụp: đánh dấu Landing mới nhất là đã xử lý để run theo lịch không ghi đè nó
    mark_landing_processed
    for d in $DAGS reconcile_landing; do airflow_cli dags unpause "$d" >/dev/null; done
}

airflow_hint() {
    echo "Airflow: http://localhost:8080 (user/mật khẩu: AIRFLOW_ADMIN_* trong $HOST_ENV)"
}

# ------------------------------------------------------------------ lệnh
# Sao lưu trạng thái mốc đầu, chỉ khi simulator đang đứng đúng mốc đó.
ensure_state0() {
    state_saved && return 0
    local plan
    plan="$(date_plan "$1")"
    [ "$(virtual_ts)" = "${plan% *}" ] \
        || die "thiếu bản sao lưu mốc đầu mà simulator đã đi tiếp. Chạy: ./demo.sh prepare --fresh"
    save_state0
}

cmd_prepare() {
    local fresh=0 ans i d plan until origin now stored
    case "${1:-}" in
        --fresh) fresh=1 ;;
        "") ;;
        *) die "tham số không hiểu: $1" ;;
    esac
    check_dates
    check_machine
    ensure_csv
    ensure_env

    if [ "$fresh" = 1 ]; then
        printf 'XOÁ toàn bộ dữ liệu của 2 stack Olist (MySQL, MinIO, Airflow, Iceberg, ClickHouse). Gõ "yes": '
        read -r ans
        [ "$ans" = yes ] || die "đã huỷ"
        docker rm -f "$DASH_NAME" >/dev/null 2>&1 || true
        lake down -v
        hosting --profile sim down -v
        for d in $STATE_VOLUMES; do docker volume rm -f "${d}_demo0" >/dev/null; done
    elif [ "$HOST_ENV_CREATED" = 1 ] && docker volume inspect olist_oltp_data >/dev/null 2>&1; then
        rm -f "$HOST_ENV"
        die "có dữ liệu cũ tạo bằng mật khẩu khác. Chạy: ./demo.sh prepare --fresh"
    fi

    # image python này cũng dùng để đọc group của docker.sock mà Airflow scheduler cần (Linux)
    set_env "$HOST_ENV" DOCKER_GID "$(docker run --rm -v /var/run/docker.sock:/var/run/docker.sock \
        python:3.11-slim stat -c %g /var/run/docker.sock | tr -d '\r')"
    # executor cần 2g (spark-defaults.conf); thấp hơn thì job treo
    if [ "$(docker info --format '{{.MemTotal}}')" -lt 11000000000 ]; then
        set_env "$LAKE_ENV" SPARK_WORKER_MEMORY 2g
    fi

    log "Dựng hosting_server"
    hosting --profile sim build simulator airflow-init
    hosting up -d
    log "Dựng lakehouse (không bật Trino)"
    lake up -d catalog-postgres minio minio-init iceberg-rest spark-master spark-worker clickhouse clickhouse-init
    lake restart spark-worker   # worker rớt khỏi master (máy ngủ, quá tải) không tự đăng ký lại, job sẽ chờ mãi
    wait_healthy oltp-mysql minio olist-iceberg-rest olist-spark-master olist-spark-worker olist-clickhouse
    low_memory_spark
    wait_airflow
    pause_all

    log "Dữ liệu tham chiếu và sự kiện replay"
    sim python seed.py
    sim python build_events.py

    i=0
    for d in $DEMO_DATES; do
        if snap_done "$i"; then
            stored="$(chq "SELECT d FROM demo_meta.snap_$i")"
            [ "$stored" = "$d" ] || die "bản chụp $i là mốc $stored, demo.conf là $d. Chạy: ./demo.sh prepare --fresh"
            echo "Mốc $d đã có bản chụp, bỏ qua"
            [ "$i" != 0 ] || ensure_state0 "$d"
            i=$((i + 1))
            continue
        fi
        plan="$(date_plan "$d")"
        until="${plan% *}"
        origin="${plan#* }"

        now="$(virtual_ts)"
        [[ "$now" = none || ! "$now" > "$until" ]] \
            || die "simulator đã ở $now, sau mốc $d (chỉ đi tới được). Chạy: ./demo.sh prepare --fresh"
        if [ "$now" != "$until" ]; then
            log "Simulator phát dữ liệu đến hết $d"
            sim python run.py bootstrap --until "$until"
        fi

        for dag in $DAGS; do
            run_dag "$dag" "demo__${d}__$(date +%Y%m%d%H%M%S)"
        done
        forecast "$origin"

        [ "$(chq "SELECT count() > 0 AND max(purchase_date) <= toDate('$d') FROM olist_gold.fact_order_summary")" = 1 ] \
            || die "ClickHouse không khớp mốc $d: $(summary)"
        log "Chụp mốc $d"
        summary
        take_snapshot "$i" "$d"
        [ "$i" != 0 ] || ensure_state0 "$d"
        i=$((i + 1))
    done

    restore_state0
    restore_snapshot 0
    [ "${DEMO_LIVE_DAGS:-0}" != 1 ] || enable_dags
    start_dashboard
    log "Sẵn sàng demo"
    airflow_hint
    cmd_status
}

cmd_up() {
    check_dates
    [ -f "$HOST_ENV" ] && [ -f "$LAKE_ENV" ] || die "chưa prepare"
    lake up -d clickhouse
    hosting up -d oltp-mysql airflow-webserver airflow-scheduler   # OLTP để "next" phát dữ liệu vào
    wait_healthy olist-clickhouse oltp-mysql
    pause_all   # DAG còn unpause (prepare bị ngắt giữa chừng) sẽ chạy theo lịch và ghi đè dữ liệu demo
    snap_done 0 || die "chưa có bản chụp, chạy ./demo.sh prepare"
    [ "${DEMO_LIVE_DAGS:-0}" != 1 ] || enable_dags
    start_dashboard
    airflow_hint
    cmd_status
}

cmd_status() {
    local i
    i="$(current_index)"
    echo "Đang ở mốc $(chq "SELECT d FROM demo_meta.snap_$i") (bản chụp $i)"
    summary
}

cmd_next() {
    local i n d
    i="$(current_index)"
    n=$((i + 1))
    if ! snap_done "$n"; then
        echo "Đã ở mốc cuối. ./demo.sh reset để về đầu."
        return 0
    fi
    echo "Trước:"; summary
    d="$(chq "SELECT d FROM demo_meta.snap_$n")"
    restore_snapshot "$n"
    echo "Sau (mốc $d):"; summary
    echo 'Streamlit tự cập nhật sau vài giây. Power BI: bấm Refresh.'
    log "Simulator phát dữ liệu vào OLTP đến hết $d"
    sim python -c 'import sys, runpy, datetime as dt
until = dt.date.fromisoformat(sys.argv[1]) + dt.timedelta(days=1)
sys.argv = ["run.py", "bootstrap", "--until", until.isoformat() + "T00:00:00"]
runpy.run_path("run.py", run_name="__main__")' "$d"
}

# Chạy thật toàn luồng cho mốc kế, không dùng bản chụp. Theo dõi trên Airflow; dashboard tự cập nhật khi xong.
cmd_e2e() {
    local i n d plan dag stamp t0
    i="$(current_index)"
    n=$((i + 1))
    snap_done "$n" || { echo "Đã ở mốc cuối. ./demo.sh reset để về đầu."; return 0; }
    d="$(chq "SELECT d FROM demo_meta.snap_$n")"
    t0="$(date +%s)"
    echo "Trước:"; summary
    start_pipeline
    pause_all
    airflow_hint
    plan="$(date_plan "$d")"
    log "1/3 Simulator phát dữ liệu vào OLTP đến hết $d"
    sim python run.py bootstrap --until "${plan% *}"
    log "2/3 Airflow: OLTP -> Landing -> Bronze -> Silver -> Gold -> ClickHouse (xem tab Grid/Graph)"
    stamp="$(date +%Y%m%d%H%M%S)"
    for dag in $DAGS; do
        run_dag "$dag" "e2e__${d}__${stamp}"
    done
    forecast "${plan#* }"
    chq "CREATE OR REPLACE TABLE demo_meta.current ENGINE = MergeTree ORDER BY tuple() AS SELECT toUInt8($n) AS i"
    [ "${DEMO_LIVE_DAGS:-0}" != 1 ] || enable_dags
    log "3/3 Xong sau $(( ($(date +%s) - t0) / 60 )) phút"
    echo "Sau (mốc $d, pipeline vừa tính):"; summary
}

cmd_reset() {
    restore_state0
    restore_snapshot 0
    [ "${DEMO_LIVE_DAGS:-0}" != 1 ] || enable_dags
    cmd_status
}

cmd_stop() {
    docker rm -f "$DASH_NAME" >/dev/null 2>&1 || true
    lake stop
    hosting stop
}

case "${1:-}" in
    prepare) shift; cmd_prepare "$@" ;;
    up)      cmd_up ;;
    next)    cmd_next ;;
    e2e)     cmd_e2e ;;
    reset)   cmd_reset ;;
    status)  cmd_status ;;
    stop)    cmd_stop ;;
    *)       sed -n '2,11p' "$0"; exit 1 ;;
esac
