--1. row count_35945
SELECT COUNT(*)
FROM staging.distributor_orders

--2.check null(python)

--3.Check duplicate order_id and product_id
SELECT order_id
	  ,count(order_id) as id_count
FROM staging.distributor_orders
GROUP BY order_id,product_id
HAVING count(order_id)>1;

--4. Validate date

SELECT *
FROM staging.distributor_orders
WHERE order_date>delivery_date;

