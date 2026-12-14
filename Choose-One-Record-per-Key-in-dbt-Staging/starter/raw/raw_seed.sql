CREATE SCHEMA raw;

-- Every ride record we received, in the order it arrived.
CREATE TABLE raw.rides (
    ride_id      text,
    started_at   text,          -- UTC
    ended_at     text,          -- UTC
    end_station  text,
    updated_at   text,          -- when the operator last changed this record (UTC)
    source_file  text,
    source_line  integer
);

INSERT INTO raw.rides VALUES
 ('R-7001', '2026-03-09T13:00:00Z', '2026-03-09T13:14:00Z', 'JC005', '2026-03-09T13:15:00Z', 'rides_0309.csv', 2),
 ('R-7002', '2026-03-09T13:20:00Z', '2026-03-09T13:20:00Z', '',      '2026-03-09T13:21:00Z', 'rides_0309.csv', 3),
 ('R-7003', '2026-03-09T14:05:00Z', '2026-03-09T14:31:00Z', 'HB101', '2026-03-09T14:32:00Z', 'rides_0309.csv', 4),
 ('R-7004', '2026-03-09T15:10:00Z', '2026-03-09T15:10:00Z', '',      '2026-03-09T15:11:00Z', 'rides_0309.csv', 5),
 ('R-7005', '2026-03-09T16:45:00Z', '2026-03-09T17:02:00Z', 'JC009', '2026-03-09T17:03:00Z', 'rides_0309.csv', 6),
 ('R-7002', '2026-03-09T13:20:00Z', '2026-03-09T13:48:00Z', 'JC034', '2026-03-09T18:00:00Z', 'rides_0309_fix.csv', 2),
 ('R-7004', '2026-03-09T15:10:00Z', '2026-03-09T15:39:00Z', 'JC115', '2026-03-09T18:00:00Z', 'rides_0309_fix.csv', 3),
 ('R-7004', '2026-03-09T15:10:00Z', '2026-03-09T15:41:00Z', 'JC115', '2026-03-09T18:00:00Z', 'rides_0309_fix.csv', 4);
