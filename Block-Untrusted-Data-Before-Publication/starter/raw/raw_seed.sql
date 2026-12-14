CREATE SCHEMA raw;
CREATE SCHEMA reporting;

-- Daily ride totals per date, as received from the operator's summary feed.
CREATE TABLE raw.daily_ride_summary (ride_date text, rides text, ride_minutes text);

INSERT INTO raw.daily_ride_summary VALUES
 ('2026-03-09', '412', '6180'),
 ('2026-03-10', '398', '5970'),
 ('2026-03-11', '405', '6075');

-- The TRUSTED table the dashboard reads. Only publish.py writes to it.
CREATE TABLE reporting.daily_rides (ride_date date, rides integer, ride_minutes integer);
INSERT INTO reporting.daily_rides VALUES
 ('2026-03-09', 412, 6180), ('2026-03-10', 398, 5970), ('2026-03-11', 405, 6075);

CREATE TABLE reporting.publish_status (report text PRIMARY KEY, published_at timestamptz, row_count integer);
INSERT INTO reporting.publish_status VALUES ('daily_rides', '2026-03-12 06:00:00+00', 3);
