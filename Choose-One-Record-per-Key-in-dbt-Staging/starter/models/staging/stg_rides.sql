-- Staging: one row per ride. When a ride was sent more than once, keep one copy.
with ranked as (
    select ride_id,
           started_at::timestamptz as started_at,
           ended_at::timestamptz   as ended_at,
           nullif(end_station, '') as end_station,
           updated_at::timestamptz as updated_at,
           source_file,
           source_line,
           row_number() over (partition by ride_id) as rn
    from {{ source('raw', 'rides') }}
)

select ride_id, started_at, ended_at,
       round(extract(epoch from ended_at - started_at) / 60) as duration_min,
       end_station, updated_at, source_file, source_line
from ranked
where rn = 1
