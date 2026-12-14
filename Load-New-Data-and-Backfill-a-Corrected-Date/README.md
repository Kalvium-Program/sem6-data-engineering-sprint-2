# 3.14 Load New Data and Backfill a Corrected Date

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Complete the half-open New York date filter in `models/analytics/fct_rides.sql`: include `start_date`, exclude `end_date`. Leave the normal load and deletion strategy unchanged.

## Task 2: Verify

From a fresh prepared lab, run `bash verify-backfill.sh`. Verify the new 12 March slice loads, 11 March becomes four rides and 114 minutes without R-9102, and 10 and 12 March are unchanged by the correction. Explain why the end boundary is 12 March.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-backfill-rides-starter](https://github.com/Kalvium-Program/sw-sem6-backfill-rides-starter/tree/9693e431c300c6fa44d68f4c3179fb80be858fd5).
