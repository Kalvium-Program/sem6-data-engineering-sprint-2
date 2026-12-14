SELECT ride_id, to_char(ended_at, 'HH24:MI') AS ended, duration_min, end_station,
       source_file, source_line
FROM staging.stg_rides ORDER BY ride_id;
