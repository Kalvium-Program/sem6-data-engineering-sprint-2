-- Candidate: tonight's version of the report. Nobody reads it until it is published.
select ride_date::date        as ride_date,
       rides::integer         as rides,
       ride_minutes::integer  as ride_minutes
from {{ source('raw', 'daily_ride_summary') }}
