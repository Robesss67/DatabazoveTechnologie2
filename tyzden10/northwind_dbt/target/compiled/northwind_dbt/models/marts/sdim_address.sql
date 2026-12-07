SELECT
    ROW_NUMBER() OVER (ORDER BY address)::INT AS address_id,
    address AS address_name
FROM (SELECT DISTINCT address FROM "northwind_dbt"."dbt_silver"."stg_customers") a