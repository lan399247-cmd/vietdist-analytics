-- create staging.distributors
DROP TABLE IF EXISTS staging.distributors;

CREATE TABLE staging.distributors AS

SELECT
   index
  ,distributor_id
  ,distributor_name
  ,tier
  ,channel
  ,province
  ,region
  ,contact_person
  ,CONCAT('0', phone::TEXT) AS phone
  ,email
  ,tax_code::text as tax_code
  ,TO_DATE(join_date,'YYYY-MM-DD') AS join_date
  ,credit_limit
  ,status
  ,assigned_supervisor_id
   
FROM raw.distributors;


