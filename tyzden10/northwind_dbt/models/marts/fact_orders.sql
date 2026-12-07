{{ config(
    indexes=[
        {'columns': ['date_id']},
        {'columns': ['customer_id']},
        {'columns': ['employee_id']},
        {'columns': ['shipper_id']},
        {'columns': ['product_id']}
    ]
) }}

SELECT
    od.order_detail_id,
    od.quantity,
    p.price AS product_price,
    dd.date_id,
    dc.customer_id,
    de.employee_id,
    ds.shipper_id,
    dp.product_id
FROM {{ ref('stg_orderdetails') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('stg_products') }} p ON p.product_id = od.product_id
JOIN {{ ref('dim_customer') }} dc ON dc.customer_id = o.customer_id
JOIN {{ ref('dim_employee') }} de ON de.employee_id = o.employee_id
JOIN {{ ref('dim_shippers') }} ds ON ds.shipper_id = o.shipper_id
JOIN {{ ref('dim_product') }} dp ON dp.product_id = od.product_id
JOIN {{ ref('dim_date') }} dd ON dd.date_id = TO_CHAR(o.order_date, 'YYYYMMDD')::INT