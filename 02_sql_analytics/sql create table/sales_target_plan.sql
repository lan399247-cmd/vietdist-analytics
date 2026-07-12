DROP TABLE IF EXISTS staging.sales_target_plan;

CREATE TABLE staging.sales_target_plan AS
SELECT
    index,
    plan_version,
    TO_DATE(version_date, 'YYYY-MM-DD') AS version_date,
    TO_DATE(effective_from, 'YYYY-MM-DD') AS effective_from,
    TO_DATE(effective_to, 'YYYY-MM-DD') AS effective_to,
    employee_id,
    employee_name,
    region,
    team,
    year::INTEGER AS year,
    month::INTEGER AS month,
    target_revenue::NUMERIC(18,2) AS target_revenue,
    target_quantity::INTEGER AS target_quantity,
    target_new_customers::INTEGER AS target_new_customers,
    source_file,
    source_platform,
    ingested_at,
    batch_id
FROM raw.sales_target_plan;