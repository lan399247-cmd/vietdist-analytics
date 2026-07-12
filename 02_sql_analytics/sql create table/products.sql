DROP TABLE IF EXISTS staging.products;

CREATE TABLE staging.products AS
SELECT
    index,
    product_id,
    TRIM(product_name) AS product_name,
    INITCAP(TRIM(category)) AS category,
    INITCAP(TRIM(sub_category)) AS sub_category,
    UPPER(TRIM(unit)) AS unit,
    unit_price::NUMERIC(18,2) AS unit_price,
    cost_price::NUMERIC(18,2) AS cost_price,
    weight_gram::INTEGER AS weight_gram,
    status,
    TO_DATE(launch_date, 'YYYY-MM-DD') AS launch_date
FROM raw.products;