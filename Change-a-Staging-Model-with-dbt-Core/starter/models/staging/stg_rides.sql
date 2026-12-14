-- Staging: typed rides, one row per ride.
select ride_id,
       started_at::timestamptz as started_at,
       left(started_at, 10)::date as ride_date,
       member_casual
from {{ source('raw', 'rides') }}
