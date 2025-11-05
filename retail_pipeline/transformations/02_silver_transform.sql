
-- Create a silver table with clean data
CREATE OR REPLACE TABLE retail_demo.retail.orders_silver_2 AS
SELECT
  CAST(order_id AS INT) AS order_id,
  CAST(customer_id AS INT) AS customer_id,
  TO_DATE(order_date) AS order_date,
  TRIM(product) AS product,
  CAST(quantity AS INT) AS quantity,
  CAST(price AS DOUBLE) AS price,
  (quantity * price) AS total_amount,
  coalesce(ingestion_ts, current_timestamp()) AS ingest_time
FROM (
    SELECT order_id, customer_id, order_date, product, quantity, price, ingestion_ts
    FROM retail_demo.retail.orders_bronze
    UNION ALL
    SELECT order_id, customer_id, order_date, product, quantity, price, ingest_time
    FROM retail_demo.retail.orders_bronze_json
);