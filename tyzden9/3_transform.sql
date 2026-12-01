\set ON_ERROR_STOP ON

CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE IF NOT EXISTS gold.dim_time (
    time_id INT PRIMARY KEY,
    rated_time TIME,
    hour INT,
    minute INT,
    second INT,
    time_of_day VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS gold.dim_date (
    date_id INT PRIMARY KEY,
    rated_at DATE,
    day INT,
    month INT,
    year INT,
    day_of_week INT,
    day_name VARCHAR(20),
    week INT,
    month_name VARCHAR(20),
    quarter INT
);

CREATE TABLE IF NOT EXISTS gold.dim_user (
    user_id INT PRIMARY KEY,
    age INT,
    age_group VARCHAR(50),
    gender VARCHAR(10),
    occupation VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS gold.dim_movies (
    movie_id INT PRIMARY KEY,
    title TEXT,
    release_year INT,
    genres TEXT
);

CREATE TABLE IF NOT EXISTS gold.fact_rating (
    rating_id INT PRIMARY KEY,
    user_id INT REFERENCES gold.dim_user(user_id),
    movie_id INT REFERENCES gold.dim_movies(movie_id),
    date_id INT REFERENCES gold.dim_date(date_id),
    time_id INT REFERENCES gold.dim_time(time_id),
    rating NUMERIC(2,1)
);

CREATE INDEX IF NOT EXISTS idx_fact_rating_user_id ON gold.fact_rating(user_id);
CREATE INDEX IF NOT EXISTS idx_fact_rating_movie_id ON gold.fact_rating(movie_id);
CREATE INDEX IF NOT EXISTS idx_fact_rating_date_id ON gold.fact_rating(date_id);
CREATE INDEX IF NOT EXISTS idx_fact_rating_time_id ON gold.fact_rating(time_id);

BEGIN;

TRUNCATE
    gold.fact_rating,
    gold.dim_user,
    gold.dim_movies,
    gold.dim_date,
    gold.dim_time;

INSERT INTO gold.dim_date
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_id,
    d AS rated_at,
    EXTRACT(day FROM d)::INT AS day,
    EXTRACT(month FROM d)::INT AS month,
    EXTRACT(year FROM d)::INT AS year,
    EXTRACT(isodow FROM d)::INT AS day_of_week,
    TRIM(TO_CHAR(d, 'Day')) AS day_name,
    EXTRACT(week FROM d)::INT AS week,
    TRIM(TO_CHAR(d, 'Month')) AS month_name,
    EXTRACT(quarter FROM d)::INT AS quarter
FROM GENERATE_SERIES(
    (SELECT MIN(rated_at)::DATE FROM silver.stg_ratings),
    (SELECT MAX(rated_at)::DATE FROM silver.stg_ratings),
    INTERVAL '1 day'
) AS gs(d);

INSERT INTO gold.dim_time
SELECT
    TO_CHAR(MAKE_INTERVAL(secs => sec), 'HH24MISS')::INT AS time_id,
    MAKE_TIME(sec / 3600, (sec / 60) % 60, sec % 60) AS rated_time,
    sec / 3600 AS hour,
    (sec / 60) % 60 AS minute,
    sec % 60 AS second,
    CASE
        WHEN sec / 3600 BETWEEN 5 AND 11 THEN 'morning'
        WHEN sec / 3600 BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN sec / 3600 BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END AS time_of_day
FROM GENERATE_SERIES(0, 86399) AS gs(sec);

INSERT INTO gold.dim_user
SELECT
    u.user_id,
    u.age,
    ag.age_group_name AS age_group,
    u.gender,
    o.occupation_name AS occupation,
    u.zip_code
FROM silver.stg_users u
LEFT JOIN silver.stg_occupations o
    ON u.occupation_id = o.occupation_id
LEFT JOIN silver.stg_age_group ag
    ON u.age = ag.age_group_id;

INSERT INTO gold.dim_movies
SELECT
    m.movie_id,
    m.title,
    m.release_year,
    STRING_AGG(g.genre_name, ', ' ORDER BY g.genre_name) AS genres
FROM silver.stg_movies m
LEFT JOIN silver.stg_genres_movies gm
    ON m.movie_id = gm.movie_id
LEFT JOIN silver.stg_genres g
    ON gm.genre_id = g.genre_id
GROUP BY m.movie_id, m.title, m.release_year;

INSERT INTO gold.fact_rating
SELECT
    r.rating_id,
    r.user_id,
    r.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT AS time_id,
    r.rating
FROM silver.stg_ratings r;

COMMIT;