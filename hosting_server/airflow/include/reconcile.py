"""Bronze completeness check for the watermark tables (used by DAG reconcile_bronze).

Invariant: every current OLTP row whose ``sim_updated_at`` (virtual time) is at or below the committed watermark
``wm_sim__<table>`` has exactly that version (primary key + ``sim_updated_at``) somewhere in ``bronze/<table>/``.
Missing versions are reported per virtual hour.

Why it can break: windows are capped at floor(sim_state.virtual_ts) and the simulator commits rows with sim_state, so
the old wall-clock commit-lag gap no longer exists. What remains: rows written outside the simulator, a wrong/rewound
watermark, deleted Bronze objects, or Bronze objects landed before ``sim_updated_at`` existed (rejected here).
"""
import pandas as pd
from sqlalchemy import text

from bronze import BUCKET_PREFIX
from oltp import engine
from s3_utils import list_keys, read_parquet

# Primary key of each watermark table (order_reviews: surrogate review_pk, review_id is not unique)
KEYS = {
    "customers": ["customer_id"],
    "orders": ["order_id"],
    "order_items": ["order_id", "order_item_id"],
    "order_payments": ["order_id", "payment_sequential"],
    "order_reviews": ["review_pk"],
}


def _normalize(df: pd.DataFrame) -> pd.DataFrame:
    # OLTP sim_updated_at is DATETIME(3); Parquet stores microseconds -> compare at millisecond precision
    return df.assign(sim_updated_at=pd.to_datetime(df["sim_updated_at"]).dt.floor("ms"))


def oltp_versions(table: str, watermark: str) -> pd.DataFrame:
    cols = KEYS[table] + ["sim_updated_at"]
    with engine().connect() as conn:
        df = pd.read_sql(text(f"SELECT {', '.join(cols)} FROM {table} WHERE sim_updated_at <= :wm"),
                         conn, params={"wm": watermark})
    return _normalize(df)


def bronze_versions(table: str) -> tuple[pd.DataFrame, int]:
    """(distinct landed versions of ``table``, number of Parquet objects read)."""
    cols = KEYS[table] + ["sim_updated_at"]
    keys = [k for k in list_keys(f"{BUCKET_PREFIX}/{table}/") if k.endswith(".parquet")]
    frames = []
    for k in keys:
        try:
            frames.append(read_parquet(k, columns=cols).to_pandas())
        except Exception as exc:  # noqa: BLE001 - pyarrow raises different types for a missing column
            raise RuntimeError(f"{k} has no sim_updated_at column: it was landed before the virtual-time change. "
                               f"Clear bronze/ and the wm_sim__* Variables and re-ingest.") from exc
    df = pd.concat(frames, ignore_index=True) if frames else pd.DataFrame(columns=cols)
    return _normalize(df).drop_duplicates(), len(keys)


def check_table(table: str, watermark: str) -> dict:
    """Compare OLTP and Bronze; ``missing`` holds OLTP versions (<= watermark) that are absent from Bronze."""
    oltp = oltp_versions(table, watermark)
    bronze, objects = bronze_versions(table)
    on = KEYS[table] + ["sim_updated_at"]
    merged = oltp.merge(bronze, on=on, how="left", indicator=True)
    missing = merged.loc[merged["_merge"] == "left_only", on].sort_values("sim_updated_at")
    return {"table": table, "watermark": watermark, "oltp_rows": len(oltp), "bronze_versions": len(bronze),
            "bronze_objects": objects, "missing": missing}
