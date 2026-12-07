SELECT
    TRIM(employeeid)::INT AS employee_id,
    TRIM(lastname) AS last_name,
    TRIM(firstname) AS first_name,
    TRIM(birthdate)::DATE AS birthdate
FROM "northwind_dbt"."bronze"."employees"