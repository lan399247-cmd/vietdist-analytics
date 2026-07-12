-- 1. create dwh.dim_date
DROP TABLE IF EXISTS dwh.dim_date;

CREATE TABLE dwh.dim_date AS
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_key,
    d::DATE AS full_date,
    EXTRACT(DAY FROM d)::INT AS day,
    EXTRACT(MONTH FROM d)::INT AS month,
    TO_CHAR(d, 'FMMonth') AS month_name,
    EXTRACT(QUARTER FROM d)::INT AS quarter,
    EXTRACT(YEAR FROM d)::INT AS year,
    EXTRACT(WEEK FROM d)::INT AS week_of_year,
    EXTRACT(ISODOW FROM d)::INT AS day_of_week,
    TO_CHAR(d, 'FMDay') AS weekday_name,
    (EXTRACT(ISODOW FROM d) IN (6, 7)) AS is_weekend
FROM generate_series(
    DATE '2022-01-01',
    DATE '2026-12-31',
    INTERVAL '1 day'
) AS d;


-- 2. create dwh.dim_employees
DROP TABLE IF EXISTS dwh.dim_employees;

CREATE TABLE dwh.dim_employees (
    employee_key BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id TEXT NOT NULL,
    full_name TEXT,
    gender TEXT,
    date_of_birth DATE,
    position TEXT,
    region TEXT,
    team TEXT,
    email TEXT,
    phone TEXT,
    status TEXT,
    effective_from DATE NOT NULL,
    effective_to DATE NOT NULL,
    is_current BOOLEAN NOT NULL
);
INSERT INTO dwh.dim_employees (
    employee_id,
    full_name,
    gender,
    date_of_birth,
    position,
    region,
    team,
    email,
    phone,
    status,
    effective_from,
    effective_to,
    is_current
)
SELECT
    employee_id,
    full_name,
    gender,
    date_of_birth,
    position,
    region,
    team,
    email,
    phone,
    status,
    effective_date,
    DATE '9999-12-31',
    TRUE
FROM staging.employees;

-- 3. create dwh.dim_customer
DROP TABLE IF EXISTS dwh.dim_customers;

CREATE TABLE dwh.dim_customers AS
SELECT *
FROM staging.customers;

-- 4. create dwh.dim_products
DROP TABLE IF EXISTS dwh.dim_products;

CREATE TABLE dwh.dim_products AS
SELECT *
FROM staging.products;


--5. create dwh.dim_distributors
DROP TABLE IF EXISTS dwh.dim_distributors;

CREATE TABLE dwh.dim_distributors (
    distributor_key BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    distributor_id TEXT NOT NULL,
    distributor_name TEXT,
    region TEXT,
    province TEXT,
    city TEXT,
    manager TEXT,
    phone TEXT,
    email TEXT,
    status TEXT,

    effective_from DATE NOT NULL,
    effective_to DATE NOT NULL,
    is_current BOOLEAN NOT NULL,

    CONSTRAINT uq_distributor_version
        UNIQUE (distributor_id, effective_from)
);

INSERT INTO dwh.dim_distributors
(
    distributor_id,
    distributor_name,
    region,
    province,
    city,
    manager,
    phone,
    email,
    status,
    effective_from,
    effective_to,
    is_current
)
SELECT
    distributor_id,
    distributor_name,
    region,
    province,
    city,
    manager,
    phone,
    email,
    status,
    effective_date,
    DATE '9999-12-31',
    TRUE
FROM staging.distributors;