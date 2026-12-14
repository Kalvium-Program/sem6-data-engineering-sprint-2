# 3.14 The Test Ride That Would Not Leave

Finance reported 5 rides on 11 March. The operator confirmed that **R-9102** was a 1-minute staff test ride and that **R-9104** docked late, and sent a complete corrected 11 March file. The nightly run said `OK`, but 11 March still showed 5 rides.

`fct_rides` is incremental. Its normal daily branch loads only dates **newer** than the latest date already built, so an older, corrected date is never replaced. You saw that in the lesson demo. The model needs a bounded backfill window.

Work on your own. You need Docker Desktop with Compose, Python 3.12 with dbt Core, a terminal and a code editor. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

In `models/analytics/fct_rides.sql`, replace `where false` under the backfill `TODO` with a **half-open** filter on `ride_date`: from `var("start_date")` (included) to `var("end_date")` (excluded).

Do not change the daily branch or the `config` block.

**Evidence 1: Change** shows the complete `{% if is_incremental() %}` block.

## Task 2: Verify

Start from fresh data, then run the prepared check. It builds 10 and 11 March, loads the new 12 March day, applies the 11 March correction, and replays only 11 March:

```bash
docker compose down -v
docker compose up -d --wait
bash verify-backfill.sh
```

**Evidence 2: Verify** shows:
- the new day loaded with `INSERT 0 3`, and the first check with 11 March still `5` rides including `R-9102`,
- the backfill build with `INSERT 0 4`,
- the last check: `2026-03-11` **4** rides, **114** minutes, without `R-9102`,
- `2026-03-10` still **4** rides, **78** minutes, and `2026-03-12` still **3** rides, **66** minutes.

Use two captures if it does not fit on one screen.

**Explanation:** in two or three sentences, explain how R-9102 disappeared, why 10 and 12 March did not change, and why the window ends on 12 March and not 11 March.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- `var("start_date")` returns text. Quote it in SQL, such as `'{{ var("start_date") }}'`.
- Half-open means `>=` the start and `<` the end.
- `INSERT 0 4` means only 11 March was replaced. `INSERT 0 7` means your window also caught 12 March.
- On Windows PowerShell without WSL2, run the commands inside `verify-backfill.sh` one by one.
