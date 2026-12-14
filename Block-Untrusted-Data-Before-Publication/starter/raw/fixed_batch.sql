-- The operator re-sends a clean 12 March.
DELETE FROM raw.daily_ride_summary WHERE ride_date = '2026-03-12';
INSERT INTO raw.daily_ride_summary VALUES ('2026-03-12', '421', '6315');
