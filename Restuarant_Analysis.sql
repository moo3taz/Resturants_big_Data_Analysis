-- Databricks notebook source
-- MAGIC %md
-- MAGIC Data Preaparing

-- COMMAND ----------

CREATE OR REPLACE TABLE workspace.default.all_restaurants AS
SELECT
  order_id,
  CAST(order_date AS TIMESTAMP) AS order_date,
  hour,
  category,
  item_name,
  price,
  quantity,
  discount,
  total_amount,
  branch,
  payment_method,
  order_type,
  customer_id,
  rating
FROM workspace.default.copy_of_restaurant_1

UNION ALL

SELECT
  order_id,
  CAST(order_date AS TIMESTAMP) AS order_date,
  hour,
  category,
  item_name,
  price,
  quantity,
  discount,
  total_amount,
  branch,
  payment_method,
  order_type,
  customer_id,
  rating
FROM workspace.default.copy_of_restaurant_2

UNION ALL

SELECT
  order_id,
  CAST(order_date AS TIMESTAMP) AS order_date,
  hour,
  category,
  item_name,
  price,
  quantity,
  discount,
  total_amount,
  branch,
  payment_method,
  order_type,
  customer_id,
  rating
FROM workspace.default.copy_of_restaurant_5

UNION ALL

SELECT
  order_id,
  CAST(order_date AS TIMESTAMP) AS order_date,
  hour,
  category,
  item_name,
  price,
  quantity,
  discount,
  total_amount,
  branch,
  payment_method,
  order_type,
  customer_id,
  rating
FROM workspace.default.restaurant_json;

-- COMMAND ----------

select count(*) from all_restaurants

-- COMMAND ----------

-- MAGIC %md
-- MAGIC Data Cleaning
-- MAGIC

-- COMMAND ----------

SELECT
  COUNT(*) AS total_rows,
  COUNT(*) - COUNT(order_id) AS null_order_id,
  COUNT(*) - COUNT(order_date) AS null_order_date,
  COUNT(*) - COUNT(item_name) AS null_item_name,
  COUNT(*) - COUNT(price) AS null_price,
  COUNT(*) - COUNT(quantity) AS null_quantity,
  COUNT(*) - COUNT(total_amount) AS null_total_amount,
  SUM(CASE WHEN price <= 0 OR quantity <= 0 OR total_amount < 0 THEN 1 ELSE 0 END) AS invalid_numbers,
  SUM(CASE WHEN hour < 0 OR hour > 23 THEN 1 ELSE 0 END) AS invalid_hours
FROM workspace.default.all_restaurants;

-- COMMAND ----------

SELECT *
FROM workspace.default.all_restaurants
WHERE price <= 0
   OR quantity <= 0
   OR total_amount < 0
LIMIT 20;

-- COMMAND ----------

CREATE OR REPLACE TABLE workspace.default.all_restaurants_clean AS
SELECT
  order_id,
  order_date,
  hour,
  INITCAP(TRIM(category)) AS category,
  TRIM(item_name) AS item_name,
  ABS(CAST(price AS DOUBLE)) AS price,
  CAST(quantity AS BIGINT) AS quantity,
  COALESCE(CAST(discount AS DOUBLE), 0.0) AS discount,
  round(ABS(CAST(price AS DOUBLE)) * CAST(quantity AS BIGINT) - COALESCE(CAST(discount AS DOUBLE), 0.0),2) AS total_amount,
  INITCAP(TRIM(branch)) AS branch,
  UPPER(TRIM(payment_method)) AS payment_method,
  INITCAP(TRIM(order_type)) AS order_type,
  customer_id,
  rating
FROM workspace.default.all_restaurants
WHERE order_id IS NOT NULL
  AND order_date IS NOT NULL
  AND quantity > 0;

-- COMMAND ----------

select * from all_restaurants_clean

-- COMMAND ----------

-- فحص هل في order_id متكرر أكتر من مرة
SELECT
  order_id,
  COUNT(*) AS occurrences
FROM workspace.default.all_restaurants_clean
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 20;

-- COMMAND ----------

SELECT *
FROM workspace.default.all_restaurants_clean
WHERE order_id = 102417;

-- COMMAND ----------

alter table workspace.default.all_restaurants_clean
add column(
    year int,
    month int,
    day string
)



-- COMMAND ----------

update workspace.default.all_restaurants_clean
set year = year(order_date),
    month = month(order_date),
    day = date_format(order_date, 'EEEE')


-- COMMAND ----------

select * from all_restaurants_clean