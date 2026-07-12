-- create fact_sales
DROP TABLE IF EXISTS dwh.fact_sales;

CREATE TABLE dwh.fact_sales AS
SELECT
    order_id,
    order_date,
    customer_id,
    employee_id,
    product_id,
    channel,
    quantity,
    unit_price,
    discount_pct,
    discount_amount,
    gross_amount,
    net_amount,
    delivery_status,
    payment_method,
    payment_status
FROM staging.sales_transactions;

-- create dwh.fact_targets
DROP TABLE IF EXISTS dwh.fact_targets;

CREATE TABLE dwh.fact_targets AS
SELECT
    plan_version,
    version_date,
    effective_from,
    effective_to,
    employee_id,
    year,
    month,
    target_revenue,
    target_quantity,
    target_new_customers
FROM staging.sales_target_plan;


-- create dwh.fact_targets
DROP TABLE IF EXISTS dwh.fact_returns;

CREATE TABLE dwh.fact_returns AS
SELECT
    return_id,
	original_order_id,
	return_date,
	product_id,
	return_quantity,
	return_reason,
	status
FROM staging.return_transactions;

--create dwh.mart_sales_vs_target
DROP TABLE IF EXISTS dwh.mart_sales_vs_target;

CREATE TABLE dwh.mart_sales_vs_target AS

SELECT
	fs.employee_id,
	dt.year,
	dt.month,
	sum(fs.net_amount) as actual_revenue,
	MAX(ft.target_revenue) AS target_revenue,
	round(sum(fs.net_amount)*100.0/nullif(MAX(ft.target_revenue), 0),2) 
	  AS achievement_pct

FROM dwh.fact_sales fs
JOIN dwh.dim_date dt
	ON fs.order_date=dt.full_date
LEFT JOIN dwh.fact_targets ft
	ON fs.employee_id = ft.employee_id
	AND dt.year=ft.year
	AND dt.month=ft.month

GROUP BY
	fs.employee_id,
	dt.year,
	dt.month;

--create dwh.mart_distributor_performance
DROP TABLE IF EXISTS dwh.mart_distributor_performance;

CREATE TABLE dwh.mart_distributor_performance AS
SELECT
	d.distributor_id,
	dt.year,
	dt.month,
	sum(delivered_amount) as delivered_amount,
	sum(gross_amount) as gross_amount,
	sum(delivered_amount)*100.0/sum(gross_amount) as fill_rate

FROM raw.distributor_orders d
JOIN dwh.dim_date dt
	ON TO_DATE(d.order_date,'YYYY-MM-DD')=dt.full_date

GROUP BY
	d.distributor_id,
	dt.year,
	dt.month;

	
	
	


