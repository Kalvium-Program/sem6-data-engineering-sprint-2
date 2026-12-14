# 3.7 Land Two Sources in PostgreSQL

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Complete `load_rides` and `load_status` in `load_raw.py`. Use parameterized inserts, `Jsonb` for station data and the existing transaction boundary. Retain both copies of R-1042. Record source name, CSV line or JSON path, file fingerprint and run ID.

## Task 2: Verify

With a fresh disposable lab database, run `python load_raw.py` once and `docker compose exec -T db psql -U de -d bikes -f /sql/trace.sql`. Reconcile the independent file counts with 6 rides and 4 station rows. Trace both R-1042 copies to lines 4 and 7 and JC009 to `data.stations[1]`.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-raw-rides-starter](https://github.com/Kalvium-Program/sw-sem6-raw-rides-starter/tree/ffb8b9cbaa733f016534cc3ca3d8ca6afd558e14).
