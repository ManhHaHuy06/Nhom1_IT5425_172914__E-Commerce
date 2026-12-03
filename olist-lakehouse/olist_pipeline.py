"""Olist medallion pipeline entrypoint: Bronze -> Silver -> Gold.

Thin orchestrator: parse CLI args and dispatch one stage to the layer modules under layers/.
"""

from __future__ import annotations

import argparse
import uuid
from datetime import datetime, timezone

from pyspark.sql import SparkSession
from pyspark.sql import functions as F

from common.spark_utils import apply_ddl, spark_session
from layers.bronze.load_bronze import DEFAULT_SOURCE_URI, load_bronze
from layers.forecasting.core import parse_month_end
from layers.forecasting.forecast import build_monthly_forecast
from layers.gold.build_marts import EXPORT_ROOT, build_marts
from layers.silver.dimensions import build_dimensions
from layers.silver.facts import build_facts

DEFAULT_FORECAST_MAX_ORIGIN = "2018-08-31"


def build_forecast(spark: SparkSession, forecast_max_origin: str) -> None:
    forecast = build_monthly_forecast(spark, forecast_max_origin)
    forecast_count = forecast.count()
    if forecast_count == 0:
        raise RuntimeError("monthly_forecast is empty; refusing to replace the existing forecast")

    table = "iceberg.gold.monthly_forecast"
    forecast.writeTo(table).overwrite(F.lit(True))

    persisted = spark.table(table)
    row_count = persisted.count()
    if row_count == 0:
        raise RuntimeError(f"{table} is empty; refusing to export an empty forecast")
    if row_count != forecast_count:
        raise RuntimeError(
            f"{table} row count changed during write: expected {forecast_count}, found {row_count}"
        )

    export_path = f"{EXPORT_ROOT}/monthly_forecast"
    persisted.write.mode("overwrite").parquet(export_path)
    print(f"Exported {table}: {row_count} rows -> {export_path}")


STAGES = {
    "ddl": lambda spark, a: apply_ddl(spark, a.layers_dir),
    "bronze": lambda spark, a: load_bronze(spark, batch_id=a.batch_id, mode=a.mode, source_uri=a.source_uri,
                                           start_date=a.start_date, end_date=a.end_date),
    "silver-dimensions": lambda spark, a: build_dimensions(spark),
    "silver-facts": lambda spark, a: build_facts(spark),
    "gold": lambda spark, a: build_marts(spark),
    "forecast": lambda spark, a: build_forecast(spark, a.forecast_max_origin),
}


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Olist Iceberg medallion pipeline")
    parser.add_argument("--stage", required=True, choices=list(STAGES))
    parser.add_argument("--layers-dir", required=True, help="Directory with medallion layer packages (DDL + transforms)")
    parser.add_argument("--source-uri", default=DEFAULT_SOURCE_URI,
                        help=f"hosting_server Bronze prefix (default {DEFAULT_SOURCE_URI})")
    parser.add_argument("--start-date", help="Inclusive YYYY-MM-DD filter on ingest_date of incremental batches")
    parser.add_argument("--end-date", help="Inclusive YYYY-MM-DD filter, same as --start-date")
    parser.add_argument("--batch-id", help="Bronze batch_id (default: UTC timestamp + random suffix)")
    parser.add_argument("--mode", choices=["overwrite", "append"], default="overwrite", help="Bronze write mode")
    parser.add_argument(
        "--forecast-max-origin",
        help=f"Last origin month-end (YYYY-MM-DD; default: {DEFAULT_FORECAST_MAX_ORIGIN})",
    )
    args = parser.parse_args()
    # Bronze tables are unpartitioned: overwrite + date filter would keep only that ingest_date range.
    if args.stage == "bronze" and args.mode == "overwrite" and (args.start_date or args.end_date):
        parser.error("--start-date/--end-date require --mode append (OLIST_BRONZE_MODE=append); "
                     "overwrite replaces the whole Bronze table")
    if args.stage == "forecast":
        if not args.forecast_max_origin:
            args.forecast_max_origin = DEFAULT_FORECAST_MAX_ORIGIN
        try:
            parse_month_end(args.forecast_max_origin)
        except ValueError as exc:
            parser.error(str(exc))
    elif args.forecast_max_origin:
        parser.error("--forecast-max-origin can only be used with --stage forecast")
    args.batch_id = args.batch_id or (
        datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S") + "-" + uuid.uuid4().hex[:8])
    return args


def main() -> None:
    args = parse_args()
    spark = spark_session()
    try:
        STAGES[args.stage](spark, args)
    finally:
        spark.stop()


if __name__ == "__main__":
    main()
