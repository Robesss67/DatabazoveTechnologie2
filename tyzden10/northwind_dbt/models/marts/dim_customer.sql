SELECT
    c.customer_id,
    c.customer_name,
    a.address_id,
    ci.city_id,
    co.country_id
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('sdim_address') }} a ON a.address_name = c.address
LEFT JOIN {{ ref('sdim_city') }} ci ON ci.city_name = c.city AND ci.postal_code = c.postal_code
LEFT JOIN {{ ref('sdim_country') }} co ON co.country_name = c.country