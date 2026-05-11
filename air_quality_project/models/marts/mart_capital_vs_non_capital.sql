{{ config(materialized='view', schema='marts') }}

SELECT
    CASE 
        WHEN geonames_feature_code = 'PPLC' THEN 'Capital'
        ELSE 'Non-Capital'
    END AS city_type,
    AVG(pm2_5) AS avg_pm25,
    AVG(aqi) AS avg_aqi
FROM raw.weather_air_quality
GROUP BY city_type
