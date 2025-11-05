
-- Total price per day
create or replace table retail_demo.retail.orders_gold_2 as
select order_date, sum(price) as total_price_per_day
from retail_demo.retail.orders_silver
group by order_date
order by order_date;

-- Total quantity per customer
create or replace table retail_demo.retail.orders_gold_tmp_2 as
select customer_id, sum(quantity) as total_quantity
from retail_demo.retail.orders_silver
group by customer_id
order by total_quantity desc;

-- Total price and quantity per customer per day
create or replace table retail_demo.retail.orders_gold_mv_2 as
select customer_id, order_date, sum(price) as total_price, sum(quantity) as total_quantity
from retail_demo.retail.orders_silver
group by customer_id, order_date
order by order_date;

-- No. of orders per customer per day. and top 1 orders
create or replace table retail_demo.retail.orders_gold_count_2 as 
select customer_id, order_date, count(*) as total_orders
from retail_demo.retail.orders_silver
group by customer_id, order_date
order by total_orders desc
limit 1;