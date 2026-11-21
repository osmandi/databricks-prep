import argparse
from pyspark.sql import SparkSession, functions as F

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--catalog", required=True)
    p.add_argument("--schema", required=True)
    p.add_argument("--table", required=True)
    p.add_argument("--num-rows", type=int, default=1000)

    args = p.parse_args()
    spark = SparkSession.builder.getOrCreate()
    full_name = f"{args.catalog}.{args.schema}.{args.table}"

    (
        spark
        .range(args.num_rows)
        .withColumn("order_id", F.expr("uuid()"))
        .withColumn("customer_id", (F.rand() * 500).cast("int") + 1)
        .write.format("delta").mode("append").saveAsTable(full_name)
    )

main()
