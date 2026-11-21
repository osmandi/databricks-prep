import base64, json
from pyspark.sql import functions as F
import argparse

# Parse arguments
p = argparse.ArgumentParser()
p.add_argument("--catalog", required=True)
p.add_argument("--raw", required=True)
args = p.parse_args()

# Get parameters
CATALOG = args.catalog
RAW = args.raw

spark.sql(f"USE CATALOG {CATALOG}")

# Tables
(
    spark
    .range(1000)
    .write.mode("overwrite").saveAsTable(f"{RAW}.customers")
)

