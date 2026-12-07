SELECT
    p.product_id,
    p.product_name,
    p.unit,
    s.supplier_id,
    c.category_id
FROM {{ ref('stg_products') }} p
LEFT JOIN {{ ref('sdim_suppliers') }} s ON s.supplier_id = p.supplier_id
LEFT JOIN {{ ref('sdim_category') }} c ON c.category_id = p.category_id