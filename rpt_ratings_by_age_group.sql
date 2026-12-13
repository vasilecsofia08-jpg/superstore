SELECT
    du.age_group,
    COUNT(*) AS rating_count,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    COUNT(DISTINCT r.user_id) AS active_users
FROM {{ ref('fact_rating') }} r
JOIN {{ ref('dim_user') }} du ON du.user_id = r.user_id
GROUP BY du.age_group