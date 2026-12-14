CREATE SCHEMA raw;
CREATE TABLE raw.rides (ride_id text, started_at text, member_casual text);
CREATE TABLE raw.weather_daily (obs_date text, prcp text);

INSERT INTO raw.rides VALUES
 ('R-5001', '2026-03-09T12:40:00Z', 'member'),
 ('R-5002', '2026-03-09T21:10:00Z', 'casual'),
 ('R-5003', '2026-03-10T01:30:00Z', 'member'),
 ('R-5004', '2026-03-10T03:45:00Z', 'member'),
 ('R-5005', '2026-03-10T13:00:00Z', 'casual'),
 ('R-5006', '2026-03-10T17:25:00Z', 'member'),
 ('R-5007', '2026-03-10T22:50:00Z', 'member'),
 ('R-5008', '2026-03-11T02:15:00Z', 'casual'),
 ('R-5009', '2026-03-11T03:40:00Z', 'member'),
 ('R-5010', '2026-03-11T14:05:00Z', 'member'),
 ('R-5011', '2026-03-12T01:20:00Z', 'casual'),
 ('R-5012', '2026-03-12T12:55:00Z', 'member');

INSERT INTO raw.weather_daily VALUES
 ('2026-03-09', '12.7'),
 ('2026-03-10', '0.0'),
 ('2026-03-11', 'T'),
 ('2026-03-12', '0.4');
