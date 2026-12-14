# 3.2 Turn Source Records into Python Data

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Edit only `normalize_ride` in `rides.py`. Keep the exact ride identifier, parse either ISO timestamp format into an ISO date, and return `duration_sec` as an integer.

## Task 2: Verify

Run `python rides.py data/rides_week1.csv` and `python rides.py data/rides_week2.csv`. Show `000123`, the date and integer duration `540`, plus `A00981` and its date without an error. Explain why an identifier is text.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-python-records-student-starter](https://github.com/Kalvium-Program/sw-sem6-python-records-student-starter/tree/472e3bf9a03365eb55076303b75fd8d8601a154c).
