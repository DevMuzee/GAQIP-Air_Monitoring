{{ config(materialized='view', schema='marts') }}

SELECT
    pm2_5,
    pm10,
    wind_speed,
    humidity,
    pressure,
    temp,
    comfort_proxy,
    wind_pm25_interaction,
    pressure_temp_interaction,
    target_aqi_class
FROM raw.weather_air_quality
WHERE pm2_5 IS NOT NULL
