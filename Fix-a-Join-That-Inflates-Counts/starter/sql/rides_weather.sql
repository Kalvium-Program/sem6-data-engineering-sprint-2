-- Daily rides with the day's rain, for the "do riders stay home when it rains?" chart.
SET TIME ZONE 'America/New_York';

SELECT (r.started_at AT TIME ZONE 'America/New_York')::date AS ride_date,
       count(*)    AS rides,
       max(w.prcp_mm) AS prcp_mm
FROM rides r
JOIN weather_daily w
  ON w.obs_date = (r.started_at AT TIME ZONE 'America/New_York')::date
GROUP BY ride_date
ORDER BY ride_date;
