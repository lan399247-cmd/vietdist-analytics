DROP TABLE IF EXISTS staging.return_transactions;

CREATE TABLE staging.return_transactions AS
SELECT
    index,
    return_id,
    original_order_id,
    TO_DATE(return_date, 'YYYY-MM-DD') AS return_date,
    return_month::INTEGER AS return_month,
    customer_id,
    employee_id,
    product_id,
    region,
    province,
    return_quantity::INTEGER AS return_quantity,
    unit_price::NUMERIC(18,2) AS unit_price,
    return_amount::NUMERIC(18,2) AS return_amount,
    return_reason,
    status,
    source_file,
    source_platform,
    ingested_at,
    batch_id
FROM raw.return_transactions;