-- Rides. started_at is stored in UTC.
CREATE TABLE rides (
    ride_id    text PRIMARY KEY,
    started_at timestamptz NOT NULL
);

-- Daily weather, one row per (obs_date, version). The source re-issues a day
-- when it corrects it; the highest version is the current one.
CREATE TABLE weather_daily (
    obs_date date    NOT NULL,
    version  integer NOT NULL,
    prcp_mm  numeric(5,1),
    PRIMARY KEY (obs_date, version)
);

INSERT INTO rides VALUES
 ('R-3001', '2026-03-01 13:10+00'), ('R-3002', '2026-03-01 16:45+00'), ('R-3003', '2026-03-01 21:30+00'),
 ('R-3004', '2026-03-02 12:05+00'), ('R-3005', '2026-03-02 14:40+00'), ('R-3006', '2026-03-02 18:20+00'), ('R-3007', '2026-03-02 22:55+00'),
 ('R-3008', '2026-03-03 13:30+00'), ('R-3009', '2026-03-03 20:15+00'),
 ('R-3010', '2026-03-04 12:50+00'), ('R-3011', '2026-03-04 17:05+00');

INSERT INTO weather_daily VALUES
 ('2026-03-01', 1, 0.0),
 ('2026-03-02', 1, 0.3),   -- preliminary
 ('2026-03-02', 2, 6.4),   -- corrected next day
 ('2026-03-03', 1, 1.2);
-- No row yet for 2026-03-04: the source has not published it.
