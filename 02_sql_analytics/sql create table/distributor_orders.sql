DROP TABLE IF EXISTS staging.distributor_orders;

CREATE TABLE staging.distributor_orders AS

SELECT
   index
   ,order_id
   ,TO_DATE(order_date,'YYYY-MM-DD') AS order_date
   ,order_month::text as order_month
   ,order_quarter::text as order_quarter
   ,distributor_id
   ,TRIM(region) as region
   ,channel
   ,product_id
   ,product_category
   ,qty_ordered :: integer as qty_ordered
   ,qty_delivered :: integer as qty_delivered
   ,fill_rate_pct :: numeric(5,2)
   ,unit_price_list
   ,distributor_price
   ,gross_amount
   ,delivered_amount
   ,TO_DATE(expected_delivery_date,'YYYY-MM-DD') AS expected_date
   ,TO_DATE(actual_delivery_date,'YYYY-MM-DD') AS delivery_date
   ,ontime_delivery
   ,delivery_status
   ,payment_terms

FROM raw.distributor_orders;

