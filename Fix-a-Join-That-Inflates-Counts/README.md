# 3.9 Did Rain Really Bring More Riders?

The "rides vs rain" chart says 2 March, the wettest day, was also the busiest, with **8 rides**. The operations lead says 2 March had only 4 rides, and 4 March is missing although people rode that day.

The original chart query is in your starter's history, and the lesson shows its output. Its causes: `weather_daily` has two versions of 2 March, so each ride joined twice, and 4 March has no weather row yet, so an inner join dropped it.

- `rides`: 11 rides, `started_at` in UTC. The business uses New York time.
- `weather_daily`: rain per date. A corrected day gets a new row with a higher `version`; the highest version is current. 4 March is not published yet.

Work on your own. You need Docker Desktop with Compose, a terminal and a code editor. No Python is needed. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

`sql/rides_weather.sql` now has the final `SELECT` written for you. Complete the three `TODO`s:

1. **`rides_per_day`:** one row per New York date (`AT TIME ZONE 'America/New_York'`) with the number of rides.
2. **`current_weather`:** one row per `obs_date`, keeping only the highest `version`. `DISTINCT ON`, a `max(version)` subquery or `row_number()` are all fine.
3. **The join:** keep ride dates that have no weather row yet. Missing rain must stay empty and show as `unknown`, not 0.

**Evidence 1: Change** shows the complete query.

## Task 2: Verify

Run the query:

```bash
docker compose exec -T db psql -U de -d bikes -f /sql/rides_weather.sql
```

**Evidence 2: Verify** shows exactly four rows:
- `2026-03-01` 3 rides, `0.0`, `dry`
- `2026-03-02` 4 rides, `6.4`, `wet`
- `2026-03-03` 2 rides, `1.2`, `wet`
- `2026-03-04` 2 rides, empty rain, `unknown`

**Explanation:** in two or three sentences, tell the operations lead why the old chart showed 8 rides on 2 March and no 4 March, and what one row in the fixed result represents.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- Count rides per date first, then join. A date-level count joined to a date-level weather row cannot multiply.
- `SELECT DISTINCT ON (obs_date) obs_date, prcp_mm FROM weather_daily ORDER BY obs_date, version DESC` keeps one row per date.
- Which join keeps every row from the left side even without a match?
- The four counts must add up to 11, the number of rows in `rides`.
