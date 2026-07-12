DROP TABLE IF EXISTS staging.employees;

CREATE TABLE staging.employees AS
SELECT
	index
   ,employee_id
   ,full_name
   ,gender
   ,TO_DATE(date_of_birth,'YYYY-MM-DD') AS date_of_birth
   ,position
   ,region
   ,team
   ,email
   ,CONCAT('0', phone::TEXT) AS phone
   ,status
   ,version
   ,TO_DATE(effective_date,'YYYY-MM-DD') AS effective_date
   ,resign_date
   ,transfer_note
FROM raw.employees;
