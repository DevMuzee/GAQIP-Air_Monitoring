{{ config(materialized= 'view', schema='marts') }}

SELECT
    continent,
    aqi_label,
    COUNT(*) AS total_records
FROM raw.weather_air_quality
GROUP BY continent, aqi_label
