# 3.22 The Weekend Dispatch Challenge

A dispatcher says wet weekends are busier because their **total** rides are higher. They also want to count a partly delivered Sunday as a full day. Your job is to finish **Weekend Dispatch Review** and give a verdict based on **rides per eligible day**.

The prepared dashboard already has **Daily recorded rides** and **Coverage and last publication**. The reporting views include only dates with verified complete trip coverage; a verified zero counts, a partial or unknown date does not.

Work on your own. You need Docker Desktop with Compose, Python 3.12, a browser, a terminal and a code editor. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

In Metabase, choose **New → Question → Weekend Dispatch Review → Eligible Days**. Summarize with **Average of Rides**, grouped by **Weather Group**, as a bar chart. Save it as **Weekend average rides per eligible day** and add it to **Weekend Dispatch Review**. Keep the two existing cards. Do not add filters or edit the supplied views or data.

**Evidence 1: Change** shows the saved dashboard with all three cards.

## Task 2: Verify

From the starter folder, run the read-only reconciliation:

```bash
docker compose exec -T -e PGPASSWORD=dashboard_lab_read db psql -X -v ON_ERROR_STOP=1 -P expanded=auto -h 127.0.0.1 -U dashboard_reader -d metabase_lab < reconcile.sql
```

**Evidence 2: Verify** shows:
- both PostgreSQL results, readable: eligible days, total rides and average per weather group, then coverage, exclusions and last publication,
- the **Coverage and last publication** card, opened from its title.

**Explanation:** in two or three sentences, compare wet and dry totals and averages, say how many dates qualified and why two were excluded, give the last publication time, and say whether the headline holds per eligible day and what this cannot prove about rain.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- If the chart shows totals, return to the question editor and choose **Average of Rides**.
- Compare both averages from the chart with the SQL result.
- A verified zero-ride day still counts as a day; a partial day does not.
- If Metabase shows an introduction to saved questions, choose **Start exploring** without editing it.
