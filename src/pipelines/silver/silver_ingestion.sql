--  create silver layer tables for each bronze table with cleaning

CREATE STREAMING LIVE TABLE silver.sales
COMMENT "Sales Data Cleaning"
AS 
  SELECT 
    CAST(sale_id AS INT) AS sale_id,
    date_format(
    to_date(trim(order_date), 'dd/MM/yyyy'),
    'yyyy-MM-dd'
    ) AS order_date,
    CAST(customer_id AS INT) AS customer_id,
    CAST(product_id AS INT) AS product_id,
    CAST(quantity AS INT) AS quantity,
    CAST(discount AS DECIMAL(10,2)) AS discount,
    CAST(region_id AS INT) AS region_id,
    CAST(channel AS STRING) AS channel,
    CAST(promo_code AS INT) AS promo_code,
    ingestion_timestamp,
    source_file
  FROM STREAM(retail_data_lakehouse.bronze.sales);


CREATE STREAMING LIVE TABLE silver.region
COMMENT "region Data Cleaning"
AS 
SELECT 
  CAST(region_id AS INT) AS region_id,
  CAST(region_name AS STRING) AS region_name,
  CAST(country AS STRING) AS country,
  ingestion_timestamp,
  source_file
FROM STREAM(retail_data_lakehouse.bronze.region);

CREATE STREAMING LIVE TABLE silver.product
COMMENT "product Data Cleaning"
AS 
SELECT 
  CAST(product_id AS INT) AS product_id,
  CAST(product_name AS STRING) AS product_name,
  CAST(category AS STRING) AS category,
  CAST(price AS DECIMAL(10,2)) AS price,
  CAST(in_stock AS INT) AS in_stock,
  ingestion_timestamp,
  source_file
FROM STREAM(retail_data_lakehouse.bronze.product);

CREATE STREAMING LIVE TABLE silver.customer
COMMENT "customer Data Cleaning"
AS 
SELECT 
  CAST(customer_id AS INT) AS customer_id,
  CAST(first_name AS STRING) AS first_name,
  CAST(last_name AS STRING) AS last_name,
  CAST(email AS STRING) AS email,
  to_date(join_date, 'dd/MM/yyyy') AS join_date,
  CAST(vip AS STRING) AS vip,
  ingestion_timestamp,
  source_file
FROM STREAM(retail_data_lakehouse.bronze.customer);