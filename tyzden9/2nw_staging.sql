\set ON_ERROR_STOP ON

CREATE SCHEMA IF NOT EXISTS silver;

CREATE VIEW silver.stg_categories AS
SELECT
    category_id,
    TRIM(category_name) AS category_name,
    TRIM(description)   AS category_description
FROM bronze.categories;

CREATE VIEW silver.stg_customers AS
SELECT
    customer_id,
    TRIM(customer_name)             AS customer_name,
    TRIM(contact_name)              AS contact_name,
    TRIM(address)                   AS address,
    TRIM(city)                      AS city,
    NULLIF(TRIM(postal_code), '')   AS postal_code,
    TRIM(country)                   AS country
FROM bronze.customers;

CREATE VIEW silver.stg_employees AS
SELECT
    employee_id,
    TRIM(last_name)  AS last_name,
    TRIM(first_name) AS first_name,
    birth_date,
    TRIM(photo)      AS photo,
    TRIM(notes)      AS notes
FROM bronze.employees;

CREATE VIEW silver.stg_shippers AS
SELECT
    shipper_id,
    TRIM(shipper_name) AS shipper_name,
    TRIM(phone)        AS phone
FROM bronze.shippers;

CREATE VIEW silver.stg_suppliers AS
SELECT
    supplier_id,
    TRIM(supplier_name) AS supplier_name,
    TRIM(contact_name)  AS contact_name,
    TRIM(address)       AS address,
    TRIM(city)          AS city,
    TRIM(postal_code)   AS postal_code,
    TRIM(country)       AS country,
    TRIM(phone)         AS phone
FROM bronze.suppliers;

CREATE VIEW silver.stg_products AS
SELECT
    product_id,
    TRIM(product_name) AS product_name,
    supplier_id,
    category_id,
    TRIM(unit)         AS unit,
    price              AS unit_price
FROM bronze.products;

CREATE VIEW silver.stg_orders AS
SELECT
    order_id,
    customer_id,
    employee_id,
    order_date,
    shipper_id
FROM bronze.orders;

CREATE VIEW silver.stg_orderdetails AS
SELECT
    order_detail_id,
    order_id,
    product_id,
    quantity
FROM bronze.orderdetails;

SELECT * FROM silver.stg_products ORDER BY product_id LIMIT 10;
