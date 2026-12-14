# 3.15 The Day That Counted Twice

The operator's export ran twice, so the 12 March ride summary arrived **twice**. Both copies look normal: 421 rides, 6,315 minutes. Every existing test passes, so the publication gate would publish 12 March twice. You saw that in the lesson demo.

`publish.py` is the gate: it builds a candidate with dbt, and only if every required test passes does it replace the trusted report and the publication time together.

Work on your own. You need Docker Desktop with Compose, Python 3.12 with dbt Core and `psycopg`, a terminal and a code editor. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

In `models/schema.yml`, replace the `TODO` comment under `ride_date` with the generic test that fails when a `ride_date` appears more than once. Change nothing else.

**Evidence 1: Change** shows the complete `schema.yml`.

## Task 2: Verify

Start from fresh data, then run the prepared check. It shows the trusted report, delivers the duplicate batch and runs the gate, then delivers the clean file and runs the gate again:

```bash
docker compose down -v
docker compose up -d --wait
bash verify-gate.sh
```

**Evidence 2: Verify** shows:
- the bad batch: `FAIL 1 unique_daily_rides_ride_date`, `BLOCKED by:` that test and `Publication blocked`,
- the blocked-night check: 3 rows (9 to 11 March), `published_at_utc` still `2026-03-12 06:00`, `row_count` 3,
- the clean batch: every test `PASS` and `Published`,
- the clean-night check: 4 rows including 12 March **once**, a **new** `published_at_utc` and `row_count` 4.

Use two captures if it does not fit on one screen.

**Explanation:** in two or three sentences, explain what the dashboard showed on the blocked night and why that is better than tonight's numbers, and why the rows and the publication time changed together on the clean night.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- Look at how `not_null` is listed under `ride_date`. The new test goes in the same list.
- The test you need is one of dbt's four built-in generic tests.
- If `verify-gate.sh` says `Unexpected publication`, the new test is missing or under the wrong column.
- On Windows PowerShell without WSL2, run the commands inside `verify-gate.sh` one by one.
