-- 0. Preview data
SELECT * 
FROM staging.distributors
LIMIT 20;

-- 1. Row count_138
SELECT COUNT(*)
FROM staging.distributors;

-- 2. Check NULL (python: print(df.info()))

-- 3. Check duplicate Customer ID
SELECT COUNT(distinct(distributor_id))
FROM staging.distributors;

-- 4. Validate IF Credit Limit
SELECT MAX(credit_limit) AS max
	  ,MIN(credit_limit) AS min
FROM staging.distributors;

--5. Validate date
SELECT MIN(join_date)as oldest
	  ,MAX(join_date) as newest
FROM staging.distributors;  
