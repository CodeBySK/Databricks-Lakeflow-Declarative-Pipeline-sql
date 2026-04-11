CREATE OR REFRESH MATERIALIZED VIEW gold.customer_to_sales
AS
SELECT 
  -- 👤 Customer (driving table)
  c.customer_id,
  c.first_name,
  c.last_name,
  c.email,
  c.join_date,
  c.vip,

  -- 🧾 Sales
  s.sale_id,
  s.order_date,
  s.quantity,

  -- 📦 Product
  p.product_name,
  p.category,
  p.price,

  -- 🌍 Region
  r.region_name,
  r.country,

  -- 💰 Metrics
  CAST(p.price * s.quantity AS DECIMAL(10,2)) AS gross_amount,
  COALESCE(s.discount*100, 0) as discount,

  CAST(
  (p.price * s.quantity) - COALESCE(s.discount*100, 0)
AS DECIMAL(10,2)) AS net_amount

FROM retail_data_lakehouse.silver.customer c
LEFT JOIN retail_data_lakehouse.silver.sales s
  ON c.customer_id = s.customer_id
LEFT JOIN retail_data_lakehouse.silver.product p
  ON s.product_id = p.product_id
LEFT JOIN retail_data_lakehouse.silver.region r
  ON s.region_id = r.region_id;