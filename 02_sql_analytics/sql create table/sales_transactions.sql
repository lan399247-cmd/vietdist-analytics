DROP TABLE IF EXISTS staging.sales_transactions;

CREATE TABLE staging.sales_transactions AS
SELECT
    index,
    order_id,
    TO_DATE(order_date, 'YYYY-MM-DD') AS order_date,
    order_month::INTEGER AS order_month,
    order_quarter::INTEGER AS order_quarter,
    order_year::INTEGER AS order_year,
    customer_id,
    region,
    province,
    channel,
    employee_id,
    product_id,
    product_category,
    quantity::INTEGER AS quantity,
    unit_price::NUMERIC(18,2) AS unit_price,
    discount_pct::NUMERIC(5,2) AS discount_pct,
    discount_amount::NUMERIC(18,2) AS discount_amount,
    gross_amount::NUMERIC(18,2) AS gross_amount,
    net_amount::NUMERIC(18,2) AS net_amount,
    delivery_status,
    payment_method,
    payment_status,
    source_file,
    source_platform,
    ingested_at,
    batch_id
FROM raw.sales_transactions;