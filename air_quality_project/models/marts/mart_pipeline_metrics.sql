{{ config(materialized='view', schema= 'marts') }}

SELECT
    COUNT(*) AS total_rows,
    MIN(collection_time_utc) AS start_time,
    MAX(collection_time_utc) AS end_time
FROM raw.weather_air_quality
