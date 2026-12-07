
  
    

  create  table "northwind_dbt"."dbt_gold"."fact_orders__dbt_tmp"
  
  
    as
  
  (
    

SELECT
    od.order_detail_id,
    od.quantity,
    p.price AS product_price,
    dd.date_id,
    dc.customer_id,
    de.employee_id,
    ds.shipper_id,
    dp.product_id
FROM "northwind_dbt"."dbt_silver"."stg_orderdetails" od
JOIN "northwind_dbt"."dbt_silver"."stg_orders" o ON o.order_id = od.order_id
JOIN "northwind_dbt"."dbt_silver"."stg_products" p ON p.product_id = od.product_id
JOIN "northwind_dbt"."dbt_gold"."dim_customer" dc ON dc.customer_id = o.customer_id
JOIN "northwind_dbt"."dbt_gold"."dim_employee" de ON de.employee_id = o.employee_id
JOIN "northwind_dbt"."dbt_gold"."dim_shippers" ds ON ds.shipper_id = o.shipper_id
JOIN "northwind_dbt"."dbt_gold"."dim_product" dp ON dp.product_id = od.product_id
JOIN "northwind_dbt"."dbt_gold"."dim_date" dd ON dd.date_id = TO_CHAR(o.order_date, 'YYYYMMDD')::INT
  );
  