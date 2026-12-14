-- Simulate a reload: the same rows arrive in a different physical order.
-- Nothing in the data changes; only the order PostgreSQL stores them in.
CREATE TEMP TABLE reshuffle AS SELECT * FROM raw.rides;
TRUNCATE raw.rides;
INSERT INTO raw.rides SELECT * FROM reshuffle ORDER BY source_file DESC, source_line DESC;
