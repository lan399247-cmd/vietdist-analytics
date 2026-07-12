DROP TABLE IF EXISTS staging.promotion_program;

CREATE TABLE staging.promotion_program AS
SELECT
    index,
    promotion_id,
    promotion_name,
    promotion_type,
    target_channel,
    target_region,
    TO_DATE(start_date, 'YYYY-MM-DD') AS start_date,
    TO_DATE(end_date, 'YYYY-MM-DD') AS end_date,
    applicable_products,
    discount_pct::NUMERIC(5,2) AS discount_pct,
    min_order_quantity::INTEGER AS min_order_quantity,
    budget_vnd::NUMERIC(18,2) AS budget_vnd,
    actual_cost_vnd::NUMERIC(18,2) AS actual_cost_vnd,
    status,
    created_by,
    source_file,
    source_platform,
    ingested_at,
    batch_id
FROM raw.promotion_program;