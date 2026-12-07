
  
    

  create  table "northwind_dbt"."dbt_gold"."sdim_city__dbt_tmp"
  
  
    as
  
  (
    SELECT
    ROW_NUMBER() OVER (ORDER BY city, postal_code)::INT AS city_id,
    city AS city_name,
    postal_code
FROM (SELECT DISTINCT city, postal_code FROM "northwind_dbt"."dbt_silver"."stg_customers") c
  );
  