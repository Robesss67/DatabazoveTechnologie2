SELECT
    TO_CHAR(gs.d, 'YYYYMMDD')::INT AS date_id,
    gs.d::DATE AS rated_at,
    EXTRACT(day FROM gs.d)::INT AS day,
    EXTRACT(month FROM gs.d)::INT AS month,
    EXTRACT(year FROM gs.d)::INT AS year,
    EXTRACT(isodow FROM gs.d)::INT AS day_of_week,
    TRIM(TO_CHAR(gs.d, 'Day')) AS day_name,
    EXTRACT(week FROM gs.d)::INT AS week,
    TRIM(TO_CHAR(gs.d, 'Month')) AS month_name,
    EXTRACT(quarter FROM gs.d)::INT AS quarter
FROM GENERATE_SERIES(
    (SELECT MIN(rated_at)::DATE FROM {{ ref('stg_ratings') }}),
    (SELECT MAX(rated_at)::DATE FROM {{ ref('stg_ratings') }}),
    INTERVAL '1 day'
) AS gs(d)