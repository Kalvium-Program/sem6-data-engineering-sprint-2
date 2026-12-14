# 3.18 Diagnose and Recover a Failed Airflow Run

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Use `incident-notes.md` to update Step 3 in `RUNBOOK.md`: distinguish a transient timeout from a missing-column failure. State when to retry and when to wait for corrected input.

## Task 2: Verify

Run `python incident.py clean`, then `python recover.py` twice. Show all tasks succeeding, four expected dates and no duplicate date on either replay. Include these acceptance checks in the runbook.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-recover-rides-starter](https://github.com/Kalvium-Program/sw-sem6-recover-rides-starter/tree/f8e5fc6de9010b3b59a243dd0160525a19a0ec31).
