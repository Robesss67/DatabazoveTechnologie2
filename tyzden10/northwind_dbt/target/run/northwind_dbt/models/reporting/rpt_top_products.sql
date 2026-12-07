
  create view "northwind_dbt"."dbt_reporting"."rpt_top_products__dbt_tmp"
    
    
  as (
    SELECT
    p.product_name,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.quantity * f.product_price), 2) AS revenue
FROM "northwind_dbt"."dbt_gold"."fact_orders" f
JOIN "northwind_dbt"."dbt_gold"."dim_product" p ON p.product_id = f.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10
  );