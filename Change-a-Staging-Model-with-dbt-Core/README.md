# 3.10 The Rainy Monday Mystery

The "rides vs rain" report says **9 March**, the wettest day (12.7 mm), had only **2 rides**. The operations team plans to move bikes away on rainy days because of it. Before they do, check whether rides are counted on the right **New York** date.

- `raw.rides.started_at` is **text in UTC**, such as `2026-03-10T01:30:00Z`.
- New York moved its clocks forward on 8 March 2026, so this week New York is **UTC−4**.
- On the starter, `dbt show --select daily_rides_weather` gives 2, 5, 3 and 2 rides for 9 to 12 March.

Work on your own. You need Docker Desktop with Compose, Python 3.12 with dbt Core, a terminal and a code editor. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

Change only `ride_date` in `models/staging/stg_rides.sql` so it is the **New York** date of the ride's start time. Keep the other columns as they are.

Do not change `raw`, `sources.yml`, `stg_weather.sql` or the analytics model, and do not use a fixed `- interval '4 hours'`: the offset changes with daylight saving time.

**Evidence 1: Change** shows the complete `stg_rides.sql`.

## Task 2: Verify

Rebuild only the changed model and what depends on it, then look again:

```bash
dbt build --select stg_rides+
dbt show --select daily_rides_weather
```

**Evidence 2: Verify** shows:
- the build creating `stg_rides` and `daily_rides_weather` only (`PASS=2`),
- 9 March `4` rides, 10 March `5`, 11 March `2`, 12 March `1` (12 in total),
- the weather columns unchanged.

**Explanation:** in two or three sentences, tell the operations team what changed for 9 March and why, and whether "rain kills riding" still looks as strong.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- What date does `left('2026-03-10T01:30:00Z', 10)` give? What time is that in New York?
- Turn the text into a `timestamptz` first, then use `AT TIME ZONE 'America/New_York'`, then `::date`.
- `stg_rides+` means this model and everything downstream of it.
- If `dbt debug` fails on the profile, set `DBT_PROFILES_DIR=.` in this terminal.
