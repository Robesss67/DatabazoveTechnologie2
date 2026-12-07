
  create view "northwind_dbt"."dbt_reporting"."rpt_revenue_by_category__dbt_tmp"
    
    
  as (
    SELECT
    c.category_name,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.quantity * f.product_price), 2) AS revenue
FROM "northwind_dbt"."dbt_gold"."fact_orders" f
JOIN "northwind_dbt"."dbt_gold"."dim_product" p ON p.product_id = f.product_id
JOIN "northwind_dbt"."dbt_gold"."sdim_category" c ON c.category_id = p.category_id
GROUP BY c.category_name
  );