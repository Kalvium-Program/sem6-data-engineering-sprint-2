# 3.15 Block Untrusted Data Before Publication

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Add the missing reporting-grain dbt test in `models/schema.yml`. Keep the existing publication gate and tests unchanged.

## Task 2: Verify

From a fresh prepared lab, run `bash verify-gate.sh`. Verify the bad batch leaves the original three rows and publication timestamp unchanged, then the clean batch publishes four rows with 12 March once and a new timestamp.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-gate-rides-starter](https://github.com/Kalvium-Program/sw-sem6-gate-rides-starter/tree/d1e42a533c3ab6329808d33026dc495d0efbc543).
