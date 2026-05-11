{{ config(materialized='view', schema='marts') }}

WITH ranked AS (
    SELECT
        city_name,
        country_name,
        continent,
        AVG(pm2_5) AS avg_pm25,
        RANK() OVER (ORDER BY AVG(pm2_5) DESC) AS rank
    FROM raw.weather_air_quality
    WHERE pm2_5 IS NOT NULL
    GROUP BY city_name, country_name, continent
)

SELECT *
FROM ranked
WHERE rank <= 10
