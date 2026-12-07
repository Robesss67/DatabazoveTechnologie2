
  
    

  create  table "northwind_dbt"."dbt_gold"."sdim_category__dbt_tmp"
  
  
    as
  
  (
    SELECT
    category_id,
    category_name
FROM "northwind_dbt"."dbt_silver"."stg_categories"
  );
  