
-- Create bronze table from csv files
create or replace table retail_demo.retail.orders_bronze_2
as 
  select *, 
  current_timestamp() as ingestion_ts 
  from read_files(
    "dbfs:/Volumes/retail_demo/retail/raw/orders/orders_raw.csv",
    format => "csv",
    header => true
  );


-- Create bronze table from json files
create or replace table retail_demo.retail.orders_bronze_json_2 as 
select *, current_timestamp() as ingest_time
from read_files(
  "dbfs:/Volumes/retail_demo/retail/raw/orders/orders_raw.json",
  format => "json",
  multiLine => true
);