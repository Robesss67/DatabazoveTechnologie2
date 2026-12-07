
  
    

  create  table "northwind_dbt"."dbt_gold"."sdim_month__dbt_tmp"
  
  
    as
  
  (
    SELECT
    gs.m AS month_id,
    gs.m AS month,
    TRIM(TO_CHAR(MAKE_DATE(2000, gs.m, 1), 'Month')) AS month_name
FROM GENERATE_SERIES(1, 12) AS gs(m)
  );
  