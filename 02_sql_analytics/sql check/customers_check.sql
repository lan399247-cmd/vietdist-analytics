-- 0. Preview data
SELECT * 
FROM staging.customers
LIMIT 20;

-- 1. Row count
SELECT COUNT(*)
FROM staging.customers;

-- 2. Check NULL in required columns
SELECT *
FROM staging.customers
WHERE customer_id is NULL
	OR customer_name is NULL
	OR phone is NUll
	OR join_date is NULL;

-- 3. Check duplicate Customer ID
SELECT COUNT(distinct(customer_id))
FROM staging.customers;
-- nếu COUNT(distinct(customer_id))<2000 -> check cụ thể id nào bị duplicate
SELECT customer_id
	  ,count(customer_id) as count_id
FROM staging.customers
GROUP BY customer_id
HAVING count(customer_id)> 2;

-- 4. Validate IF Credit Limit
SELECT TO_CHAR(MAX(credit_limit), 'FM999,999,999') AS max
	  ,TO_CHAR(MIN(credit_limit), 'FM999,999,999') AS min
FROM staging.customers;

--5. Validate date
SELECT MIN(join_date)as oldest
	  ,MAX(join_date) as newest
FROM staging.customers;  


