DROP TABLE IF EXISTS staging.territory_mapping;

CREATE TABLE staging.territory_mapping AS
SELECT
    index,
    territory_id,
    employee_id,
    customer_id,
    region,
    team,
    TO_DATE(effective_date, 'YYYY-MM-DD') AS effective_date,
    TO_DATE(expiry_date, 'YYYY-MM-DD') AS expiry_date,
    version,
    source_file,
    source_platform,
    ingested_at,
    batch_id
FROM raw.territory_mapping;