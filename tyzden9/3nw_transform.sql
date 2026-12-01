\set ON_ERROR_STOP ON

CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE IF NOT EXISTS gold.dim_date (
    date_id INT PRIMARY KEY,
    order_date DATE,
    day INT,
    month INT,
    year INT,
    day_of_week INT,
    day_name VARCHAR(20),
    week INT,
    month_name VARCHAR(20),
    quarter INT
);

CREATE TABLE IF NOT EXISTS gold.dim_customer (
    customer_id INT PRIMARY KEY,
    customer_name TEXT,
    contact_name TEXT,
    address TEXT,
    city TEXT,
    postal_code TEXT,
    country TEXT
);

CREATE TABLE IF NOT EXISTS gold.dim_employee (
    employee_id INT PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    full_name TEXT,
    birth_date DATE
);

CREATE TABLE IF NOT EXISTS gold.dim_shipper (
    shipper_id INT PRIMARY KEY,
    shipper_name TEXT,
    phone TEXT
);

CREATE TABLE IF NOT EXISTS gold.dim_product (
    product_id INT PRIMARY KEY,
    product_name TEXT,
    unit TEXT,
    unit_price NUMERIC(10,2),
    category_id INT,
    category_name TEXT,
    category_description TEXT,
    supplier_id INT,
    supplier_name TEXT,
    supplier_city TEXT,
    supplier_country TEXT
);

CREATE TABLE IF NOT EXISTS gold.fact_order_detail (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    customer_id INT REFERENCES gold.dim_customer(customer_id),
    employee_id INT REFERENCES gold.dim_employee(employee_id),
    shipper_id INT REFERENCES gold.dim_shipper(shipper_id),
    product_id INT REFERENCES gold.dim_product(product_id),
    date_id INT REFERENCES gold.dim_date(date_id),
    quantity INT,
    unit_price NUMERIC(10,2),
    total_amount NUMERIC(12,2)
);

CREATE INDEX IF NOT EXISTS idx_fact_od_customer ON gold.fact_order_detail(customer_id);
CREATE INDEX IF NOT EXISTS idx_fact_od_employee ON gold.fact_order_detail(employee_id);
CREATE INDEX IF NOT EXISTS idx_fact_od_shipper  ON gold.fact_order_detail(shipper_id);
CREATE INDEX IF NOT EXISTS idx_fact_od_product  ON gold.fact_order_detail(product_id);
CREATE INDEX IF NOT EXISTS idx_fact_od_date     ON gold.fact_order_detail(date_id);

BEGIN;

TRUNCATE gold.fact_order_detail,
         gold.dim_customer,
         gold.dim_employee,
         gold.dim_shipper,
         gold.dim_product,
         gold.dim_date;

INSERT INTO gold.dim_date
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT,
    d::DATE,
    EXTRACT(day FROM d)::INT,
    EXTRACT(month FROM d)::INT,
    EXTRACT(year FROM d)::INT,
    EXTRACT(isodow FROM d)::INT,
    TRIM(TO_CHAR(d, 'Day')),
    EXTRACT(week FROM d)::INT,
    TRIM(TO_CHAR(d, 'Month')),
    EXTRACT(quarter FROM d)::INT
FROM GENERATE_SERIES(
    (SELECT MIN(order_date) FROM silver.stg_orders),
    (SELECT MAX(order_date) FROM silver.stg_orders),
    INTERVAL '1 day'
) AS gs(d);

INSERT INTO gold.dim_customer
SELECT customer_id, customer_name, contact_name, address, city, postal_code, country
FROM silver.stg_customers;

INSERT INTO gold.dim_employee
SELECT employee_id, first_name, last_name, first_name || ' ' || last_name, birth_date
FROM silver.stg_employees;

INSERT INTO gold.dim_shipper
SELECT shipper_id, shipper_name, phone
FROM silver.stg_shippers;

INSERT INTO gold.dim_product
SELECT
    p.product_id,
    p.product_name,
    p.unit,
    p.unit_price,
    p.category_id,
    c.category_name,
    c.category_description,
    p.supplier_id,
    s.supplier_name,
    s.city,
    s.country
FROM silver.stg_products p
LEFT JOIN silver.stg_categories c ON c.category_id = p.category_id
LEFT JOIN silver.stg_suppliers s  ON s.supplier_id = p.supplier_id;

INSERT INTO gold.fact_order_detail
SELECT
    od.order_detail_id,
    od.order_id,
    o.customer_id,
    o.employee_id,
    o.shipper_id,
    od.product_id,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT,
    od.quantity,
    p.unit_price,
    od.quantity * p.unit_price
FROM silver.stg_orderdetails od
JOIN silver.stg_orders o   ON o.order_id = od.order_id
JOIN silver.stg_products p ON p.product_id = od.product_id;

COMMIT;
