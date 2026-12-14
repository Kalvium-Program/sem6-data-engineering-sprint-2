# 3.20 Check Data Pipeline Changes in GitHub Actions

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Run `python -m pytest -q` and `dbt build --profiles-dir .` before editing. Capture the two expected failures (`unique_stg_rides_station_id`, `assert_stg_rides_matches_seed`), then fix only `models/stg_rides.sql` without dropping or changing a source station.

## Task 2: Verify

Rerun both checks; show two Python tests pass and dbt `PASS=6 ERROR=0`. Compare with the [official hosted baseline log](https://raw.githubusercontent.com/Kalvium-Program/sw-sem6-data-engineering-orientation/main/lu3-20/rides-hosted-failure.txt) ([run](https://github.com/Kalvium-Program/sw-sem6-fixture-ci-rides-starter/actions/runs/47319437348)). Label that log as baseline, not hosted proof of your fix. No PR, push or runner wait is required.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-fixture-ci-rides-starter](https://github.com/Kalvium-Program/sw-sem6-fixture-ci-rides-starter/tree/e64ebfab6fd4963ee8015196495a9e9ace05e64f).
