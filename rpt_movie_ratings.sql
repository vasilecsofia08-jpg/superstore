SELECT
    dm.movie_id,
    dm.title,
    dm.genre_name,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    COUNT(*) AS rating_count
FROM {{ ref('fact_rating') }} r
JOIN {{ ref('dim_movie') }} dm ON dm.movie_id = r.movie_id
GROUP BY dm.movie_id, dm.title, dm.genre_name
HAVING COUNT(*) >= 100