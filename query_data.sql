CREATE SCHEMA raw;
CREATE SCHEMA dim;
CREATE SCHEMA mart;

SET search_path TO raw;
SELECT *
FROM weather_air_quality
LIMIT 10;