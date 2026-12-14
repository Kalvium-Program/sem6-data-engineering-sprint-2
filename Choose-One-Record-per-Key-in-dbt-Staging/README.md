# 3.12 Choose One Record per Key in dbt Staging

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Edit the ranking rule in `models/staging/stg_rides.sql`: keep one row per ride using latest `updated_at`, then later `source_file` and later `source_line`.

## Task 2: Verify

From a fresh prepared lab, run `bash verify-order.sh`. Compare five winners before and after reshuffling. Explain why R-7004 line 4 wins and why matching outputs matter.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-dedup-rides-starter](https://github.com/Kalvium-Program/sw-sem6-dedup-rides-starter/tree/ed82833c2f88fd6d9ee2d5f34757fc645d4713ba).
