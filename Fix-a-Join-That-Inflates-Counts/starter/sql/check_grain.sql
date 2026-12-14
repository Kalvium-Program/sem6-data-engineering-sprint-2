-- Grain check: is the join key unique on each side?
-- Any row returned means that date appears more than once, so a join on it will repeat rows.

\echo '== rides: one row per local date? (rides are one row per ride, so many dates repeat: this is the "many" side) =='
SELECT (started_at AT TIME ZONE 'America/New_York')::date AS ride_date, count(*) AS rows_per_key
FROM rides
GROUP BY ride_date
HAVING count(*) > 1
ORDER BY ride_date;

\echo '== weather_daily: one row per obs_date? (should be none; any row here will multiply rides) =='
SELECT obs_date, count(*) AS rows_per_key
FROM weather_daily
GROUP BY obs_date
HAVING count(*) > 1
ORDER BY obs_date;
