
  create view "northwind_dbt"."dbt_reporting"."rpt_revenue_by_month__dbt_tmp"
    
    
  as (
    SELECT
    DATE_TRUNC('month', d.full_date)::DATE AS order_month,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.quantity * f.product_price), 2) AS revenue
FROM "northwind_dbt"."dbt_gold"."fact_orders" f
JOIN "northwind_dbt"."dbt_gold"."dim_date" d ON d.date_id = f.date_id
GROUP BY DATE_TRUNC('month', d.full_date)
  );