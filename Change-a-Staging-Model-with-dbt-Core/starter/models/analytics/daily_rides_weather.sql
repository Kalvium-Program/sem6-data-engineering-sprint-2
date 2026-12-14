-- One row per New York date: rides that day and the day's weather.
with rides_per_day as (
    select ride_date, count(*) as rides
    from {{ ref('stg_rides') }}
    group by ride_date
)

select r.ride_date,
       r.rides,
       w.prcp_mm,
       case when w.prcp_mm is null then 'unknown'
            when w.is_trace        then 'trace'
            when w.prcp_mm >= 1.0  then 'wet'
            else 'dry' end as weather
from rides_per_day r
left join {{ ref('stg_weather') }} w on w.obs_date = r.ride_date
order by r.ride_date
