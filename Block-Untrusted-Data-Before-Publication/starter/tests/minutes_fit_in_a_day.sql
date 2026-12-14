-- A singular test: it FAILS if this query returns any rows.
-- A bike can be ridden at most 1,440 minutes a day; the fleet has 600 bikes.
select ride_date, ride_minutes
from {{ ref('daily_rides') }}
where ride_minutes > 600 * 1440
