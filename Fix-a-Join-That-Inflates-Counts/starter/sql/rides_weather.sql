-- Daily rides with the day's rain, for the "do riders stay home when it rains?" chart.
-- Target grain: exactly one row per New York date.
SET TIME ZONE 'America/New_York';

WITH rides_per_day AS (
    -- TODO 1: return one row per New York date (ride_date) with the number of rides (rides).
    SELECT NULL::date AS ride_date, NULL::bigint AS rides
),
current_weather AS (
    -- TODO 2: return one row per obs_date, keeping only the highest version's prcp_mm.
    SELECT NULL::date AS obs_date, NULL::numeric AS prcp_mm
)
SELECT r.ride_date,
       r.rides,
       w.prcp_mm,
       CASE WHEN w.prcp_mm IS NULL THEN 'unknown'
            WHEN w.prcp_mm >= 1.0 THEN 'wet'
            ELSE 'dry' END AS weather
FROM rides_per_day r
JOIN current_weather w ON w.obs_date = r.ride_date   -- TODO 3: keep ride dates that have no weather yet
ORDER BY r.ride_date;
