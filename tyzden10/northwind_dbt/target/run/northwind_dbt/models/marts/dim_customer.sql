
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_customer__dbt_tmp"
  
  
    as
  
  (
    SELECT
    c.customer_id,
    c.customer_name,
    a.address_id,
    ci.city_id,
    co.country_id
FROM "northwind_dbt"."dbt_silver"."stg_customers" c
LEFT JOIN "northwind_dbt"."dbt_gold"."sdim_address" a ON a.address_name = c.address
LEFT JOIN "northwind_dbt"."dbt_gold"."sdim_city" ci ON ci.city_name = c.city AND ci.postal_code = c.postal_code
LEFT JOIN "northwind_dbt"."dbt_gold"."sdim_country" co ON co.country_name = c.country
  );
  