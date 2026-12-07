
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_employee__dbt_tmp"
  
  
    as
  
  (
    SELECT
    employee_id,
    last_name,
    first_name,
    birthdate
FROM "northwind_dbt"."dbt_silver"."stg_employees"
  );
  