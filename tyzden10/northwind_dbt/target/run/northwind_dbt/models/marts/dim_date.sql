
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_date__dbt_tmp"
  
  
    as
  
  (
    SELECT
    TO_CHAR(gs.d, 'YYYYMMDD')::INT AS date_id,
    gs.d::DATE AS full_date,
    EXTRACT(day FROM gs.d)::INT AS day,
    EXTRACT(week FROM gs.d)::INT AS week,
    EXTRACT(year FROM gs.d)::INT AS year,
    EXTRACT(month FROM gs.d)::INT AS month_id,
    EXTRACT(quarter FROM gs.d)::INT AS quarter_id,
    EXTRACT(isodow FROM gs.d)::INT AS day_of_week_id
FROM GENERATE_SERIES(
    (SELECT MIN(order_date) FROM "northwind_dbt"."dbt_silver"."stg_orders"),
    (SELECT MAX(order_date) FROM "northwind_dbt"."dbt_silver"."stg_orders"),
    INTERVAL '1 day'
) AS gs(d)
  );
  