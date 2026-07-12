-- create staging.customers
DROP TABLE IF EXISTS staging.customers;

CREATE TABLE staging.customers AS

SELECT
   index,
   TRIM(customer_id) AS customer_id,
   TRIM(customer_name)AS customer_name,
   TRIM(customer_type)AS customer_type,
   TRIM(channel)AS channel,
   TRIM(province) AS province,
   TRIM(region) AS region,
   TRIM(address)AS address,
	CONCAT('0', phone::TEXT) AS phone,
	tax_code::TEXT AS tax_code,
	TO_DATE(join_date,'YYYY-MM-DD') AS join_date,
	credit_limit,
	TRIM(status) AS status,
	source_file,
	source_platform,
	ingested_at,
	batch_id

FROM raw.customers;


