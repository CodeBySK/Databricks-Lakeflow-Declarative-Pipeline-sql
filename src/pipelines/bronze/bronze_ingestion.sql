--  load customer data to bronze layer 
CREATE STREAMING LIVE TABLE bronze.customer 
COMMENT " Raw Customer Data from landing to Bronze Schema"
AS 
SELECT 
  *,
  current_timestamp() AS ingestion_timestamp,
  _metadata.file_name AS source_file
   FROM cloud_files (
  '${landing_path}customer/',
  'csv',
  map('header', 'true')
);

--  load region data to bronze layer 
CREATE STREAMING LIVE TABLE bronze.region 
COMMENT " Raw Region Data from landing to Bronze Schema"
AS 
SELECT 
  *,
  current_timestamp() AS ingestion_timestamp,
  _metadata.file_name AS source_file
   FROM cloud_files (
  '${landing_path}region/',
  'csv',
  map('header', 'true')
);

--  load products data to bronze layer 
CREATE STREAMING LIVE TABLE bronze.product
COMMENT " Raw products Data from landing to Bronze Schema"
AS 
SELECT 
  *,
  current_timestamp() AS ingestion_timestamp,
  _metadata.file_name AS source_file
  FROM cloud_files (
  '${landing_path}product/',
  'csv',
  map('header', 'true')
);

--  load sales data to bronze layer 
CREATE STREAMING LIVE TABLE bronze.sales
COMMENT " Raw sales Data from landing to Bronze Schema"
AS 
SELECT 
  *,
  current_timestamp() AS ingestion_timestamp,
  _metadata.file_name AS source_file
  FROM cloud_files (
  '${landing_path}sales/',
  'csv',
  map('header', 'true')
);
