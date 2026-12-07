SELECT
    c.category_name,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.quantity * f.product_price), 2) AS revenue
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_product') }} p ON p.product_id = f.product_id
JOIN {{ ref('sdim_category') }} c ON c.category_id = p.category_id
GROUP BY c.category_name