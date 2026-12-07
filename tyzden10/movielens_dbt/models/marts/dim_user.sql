SELECT
    u.user_id,
    u.age,
    COALESCE(ag.age_group_name, 'unknown') AS age_group,
    u.gender,
    COALESCE(o.occupation_name, 'unknown') AS occupation,
    u.zip_code
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_occupations') }} o ON u.occupation_id = o.occupation_id
LEFT JOIN {{ ref('stg_age_group') }} ag ON u.age = ag.age_group_id