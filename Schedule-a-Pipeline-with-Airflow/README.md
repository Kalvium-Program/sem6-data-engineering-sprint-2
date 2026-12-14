# 3.16 Schedule a Pipeline with Airflow

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

In `dags/daily_rides.py`, fix the dependency so publication waits for `check_candidate`. Keep the supplied schedule and explain what data window the 06:00 New York run covers.

## Task 2: Verify

Run `python check_dag.py` and `python show_schedule.py`. Show the failed check, publication `upstream_failed`, and the unchanged three trusted rows. Label schedule output as a timetable example, not run history. No Docker or live scheduler is needed.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-airflow-rides-starter](https://github.com/Kalvium-Program/sw-sem6-airflow-rides-starter/tree/8e7957c0691cf207c85fa54c0b77a027e3a5eb4d).
