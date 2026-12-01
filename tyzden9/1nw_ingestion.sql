\set ON_ERROR_STOP ON
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.categories (
    category_id INT,
    category_name TEXT,
    description TEXT,
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.customers (
    customer_id INT,
    customer_name TEXT,
    contact_name TEXT,
    address TEXT,
    city TEXT,
    postal_code TEXT,
    country TEXT,
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.employees (
    employee_id INT,
    last_name TEXT,
    first_name TEXT,
    birth_date DATE,
    photo TEXT,
    notes TEXT,
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.shippers (
    shipper_id INT,
    shipper_name TEXT,
    phone TEXT,
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.suppliers (
    supplier_id INT,
    supplier_name TEXT,
    contact_name TEXT,
    address TEXT,
    city TEXT,
    postal_code TEXT,
    country TEXT,
    phone TEXT,
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.products (
    product_id INT,
    product_name TEXT,
    supplier_id INT,
    category_id INT,
    unit TEXT,
    price NUMERIC(10,2),
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.orders (
    order_id INT,
    customer_id INT,
    employee_id INT,
    order_date DATE,
    shipper_id INT,
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.orderdetails (
    order_detail_id INT,
    order_id INT,
    product_id INT,
    quantity INT,
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

BEGIN;

TRUNCATE bronze.categories,
         bronze.customers,
         bronze.employees,
         bronze.shippers,
         bronze.suppliers,
         bronze.products,
         bronze.orders,
         bronze.orderdetails;

\copy bronze.categories (category_id,category_name,description) FROM 'data/northwind/categories.csv' WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE)
\copy bronze.customers (customer_id,customer_name,contact_name,address,city,postal_code,country) FROM 'data/northwind/customers.csv' WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE)
\copy bronze.employees (employee_id,last_name,first_name,birth_date,photo,notes) FROM 'data/northwind/employees.csv' WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE)
\copy bronze.shippers (shipper_id,shipper_name,phone) FROM 'data/northwind/shippers.csv' WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE)
\copy bronze.suppliers (supplier_id,supplier_name,contact_name,address,city,postal_code,country,phone) FROM 'data/northwind/suppliers.csv' WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE)
\copy bronze.products (product_id,product_name,supplier_id,category_id,unit,price) FROM 'data/northwind/products.csv' WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE)
\copy bronze.orders (order_id,customer_id,employee_id,order_date,shipper_id) FROM 'data/northwind/orders.csv' WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE)
\copy bronze.orderdetails (order_detail_id,order_id,product_id,quantity) FROM 'data/northwind/orderdetails.csv' WITH (FORMAT CSV, DELIMITER ';', HEADER TRUE)

COMMIT;
