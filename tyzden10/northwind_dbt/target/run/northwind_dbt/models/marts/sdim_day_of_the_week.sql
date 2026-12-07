
  
    

  create  table "northwind_dbt"."dbt_gold"."sdim_day_of_the_week__dbt_tmp"
  
  
    as
  
  (
    SELECT
    gs.n AS day_of_week_id,
    TRIM(TO_CHAR(DATE '2024-01-01' + (gs.n - 1), 'Day')) AS day_of_week
FROM GENERATE_SERIES(1, 7) AS gs(n)
  );
  