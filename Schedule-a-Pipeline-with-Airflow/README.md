# 3.16 The Duplicate Day That Reached the Dashboard

Last night, 12 March arrived **twice** in the ride file. `check_candidate` caught it and failed, but `publish_report` ran anyway and the dashboard showed 12 March twice. You saw the same fault in the rain pipeline demo.

In the starter DAG, `publish_report` waits only for `build_candidate`, so it does not care whether the check passed.

Work on your own. You need Python 3.12 with Airflow 3.2.2 (installed with the constraints file), a terminal and a code editor. Windows: use WSL2 Ubuntu. No Docker is needed. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

In `dags/daily_rides.py`, replace the line under the `TODO` so that `publish_report` waits for `check_candidate`. Change nothing else.

**Evidence 1: Change** shows the complete dependency lines.

## Task 2: Verify

Run both scripts:

```bash
python check_dag.py
python show_schedule.py
```

**Evidence 2: Verify** shows:
- `publish_report waits for: check_candidate` and the rule `PASS`,
- the run: `check_candidate` `failed`, `publish_report` **`upstream_failed`**, `dag run` `failed`,
- the trusted report with **3** rows (9, 10 and 11 March),
- the `show_schedule.py` output. It is a worked example of the timetable, not run history.

**Explanation:** in two or three sentences, explain what `upstream_failed` means for the dashboard, and which data interval the run starting at **06:00 on 12 March** covers.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- `a >> b` means b waits for a.
- Replace the old arrow; do not add a second one next to it.
- `show_schedule.py` prints run start time and data interval side by side.
- If Airflow will not install, check Python 3.12 and, on Windows, that you are inside WSL2.
