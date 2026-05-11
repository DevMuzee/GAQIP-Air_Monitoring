{{ config(materialized='view', schema='marts') }}

SELECT
    city_name,
    country_name,
    AVG(comfort_proxy) AS avg_comfort,
    AVG(aqi) AS avg_aqi
FROM raw.weather_air_quality
GROUP BY city_name, country_name
ORDER BY avg_comfort DESC
