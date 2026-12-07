
  
    

  create  table "northwind_dbt"."dbt_gold"."sdim_suppliers__dbt_tmp"
  
  
    as
  
  (
    SELECT
    supplier_id,
    supplier_name,
    address,
    city,
    country
FROM "northwind_dbt"."dbt_silver"."stg_suppliers"
  );
  