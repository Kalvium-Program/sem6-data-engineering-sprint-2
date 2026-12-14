# 3.12 Which Copy Is the Real Ride?

The ride operator resends a ride when it corrects it, and some resends arrive more than once. After a reload, the dashboard showed R-7004 with **0 minutes and no end station**; the day before it showed 31 minutes. Nobody changed the data.

The starter's `row_number()` has no `ORDER BY`, so PostgreSQL may keep any copy, and the `unique` test still passes. You saw that in the lesson demo.

The team's agreed rule: keep the copy with the **latest `updated_at`**; if two copies tie, the **later file** wins; if they still tie, the **later line** wins.

Work on your own. You need Docker Desktop with Compose, Python 3.12 with dbt Core, a terminal and a code editor. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

Edit `models/staging/stg_rides.sql`. Change only the `row_number()` line so it orders by:

1. `updated_at` as a timestamp, latest first,
2. then `source_file`, later first,
3. then `source_line`, later first.

**Evidence 1: Change** shows the complete model.

## Task 2: Verify

Start from fresh data, then run the prepared check. It builds, prints the winners, reshuffles the raw rows, builds again and prints the winners again:

```bash
docker compose down -v
docker compose up -d --wait
bash verify-order.sh
```

**Evidence 2: Verify** shows both `check.sql` outputs, each with:
- 5 rows, one per ride, and both dbt tests `PASS`,
- `R-7002` ending at `13:48`, 28 minutes, `JC034`, from `rides_0309_fix.csv` line `2`,
- `R-7004` ending at `15:41`, 31 minutes, `JC115`, from `rides_0309_fix.csv` line `4`,
- the two outputs identical.

Use two captures if it does not fit on one screen.

**Explanation:** in two or three sentences, explain why R-7004 line 4 wins over line 3, and how the two identical outputs show the rule no longer depends on row order.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- `updated_at` is text. Cast it with `::timestamptz` before comparing times.
- Each key in `order by` needs its own `desc`.
- R-7004 lines 3 and 4 have the same `updated_at` and the same file. Only the line number separates them.
- On Windows PowerShell without WSL2, run the five commands inside `verify-order.sh` one by one.
