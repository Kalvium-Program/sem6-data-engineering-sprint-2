# 3.10 Change a Staging Model with dbt Core

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Change only `ride_date` in `models/staging/stg_rides.sql`. Interpret the source as UTC and derive the `America/New_York` date without a fixed offset.

## Task 2: Verify

Run `dbt build --select stg_rides+` then `dbt show --select daily_rides_weather`. Verify the four counts are 4, 5, 2 and 1, with unchanged weather. Explain why the 9 March baseline had only two rides.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-dbt-rides-starter](https://github.com/Kalvium-Program/sw-sem6-dbt-rides-starter/tree/893116a59f9e903e23b1a50f0585ba718c6767f7).
