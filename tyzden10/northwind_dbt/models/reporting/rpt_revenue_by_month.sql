SELECT
    DATE_TRUNC('month', d.full_date)::DATE AS order_month,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.quantity * f.product_price), 2) AS revenue
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY DATE_TRUNC('month', d.full_date)