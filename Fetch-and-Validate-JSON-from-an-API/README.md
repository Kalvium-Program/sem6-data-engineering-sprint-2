# 3.4 Fetch and Validate JSON from an API

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

In `fetch_status.py`, complete the fetch and station validation functions. Use a five-second timeout, reject HTTP errors before parsing JSON, and report missing, non-integer or negative bike counts without coercing them.

## Task 2: Verify

With the local server already running, run `python fetch_status.py` and `python fetch_status.py http://127.0.0.1:8002/gbfs-maintenance/station_status.json`. Show six received, three accepted, three rejection reasons and total 21; the maintenance request must report HTTP 503 without a total.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-api-stations-starter](https://github.com/Kalvium-Program/sw-sem6-api-stations-starter/tree/8898d90f34cb53adb5e5fb74cd831c3c56eac6e0).
