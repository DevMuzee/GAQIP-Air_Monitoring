{{ config(materialized='view', schema= 'marts') }}

SELECT
    wind_speed,
    pm2_5,
    wind_pm25_interaction,
    city_name
FROM raw.weather_air_quality
WHERE wind_speed IS NOT NULL
  AND pm2_5 IS NOT NULL
