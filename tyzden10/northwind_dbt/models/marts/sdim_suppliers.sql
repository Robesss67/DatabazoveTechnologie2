SELECT
    supplier_id,
    supplier_name,
    address,
    city,
    country
FROM {{ ref('stg_suppliers') }}