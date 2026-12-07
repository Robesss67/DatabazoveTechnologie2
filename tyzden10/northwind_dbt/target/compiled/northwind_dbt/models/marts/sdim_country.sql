SELECT
    ROW_NUMBER() OVER (ORDER BY country)::INT AS country_id,
    country AS country_name
FROM (SELECT DISTINCT country FROM "northwind_dbt"."dbt_silver"."stg_customers") c