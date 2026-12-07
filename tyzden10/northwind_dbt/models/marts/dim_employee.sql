SELECT
    employee_id,
    last_name,
    first_name,
    birthdate
FROM {{ ref('stg_employees') }}