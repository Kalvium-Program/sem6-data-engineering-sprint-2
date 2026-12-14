> Reference from the original starter. Run setup before the timer. **Use the two tasks in `../README.md` for submission.** Commands below may show the original lab walkthrough; do not run its baseline unless the new task requests it. Stop the current Compose lab with `docker compose down` before switching labs.

# dbt practice: block untrusted data before publication, daily rides

Needs Docker Desktop (with Compose), Python 3.12 (the course pins 3.12; see `.python-version`) and Git. Everything runs on your laptop.

```bash
docker compose up -d --wait          # PostgreSQL 16; raw data and the trusted report already loaded
python3.12 -m venv .venv          # Windows: py -3.12 -m venv .venv
source .venv/bin/activate            # Windows: .venv\Scripts\activate
pip install -r requirements.txt
export DBT_PROFILES_DIR=.            # Windows PowerShell: $env:DBT_PROFILES_DIR="."
export DATABASE_URL=postgresql://de:de@localhost:5432/bikes
dbt debug                            # should end with "All checks passed!"
```

Two places hold the report:

- `candidate.daily_rides`: tonight's version, built by `dbt build`. Nobody reads it.
- `reporting.daily_rides`: the **trusted** version the dashboard reads. Only `publish.py` writes to it, and only if every dbt test passed.

Tonight's run:

```bash
docker compose exec db psql -U de -d bikes -f /raw/check.sql       # the trusted report now
docker compose exec db psql -U de -d bikes -f /raw/bad_batch.sql   # tonight's delivery arrives
python publish.py --baseline                                      # classroom-only baseline, before adding unique
docker compose exec db psql -U de -d bikes -f /raw/check.sql
```

After the classroom baseline, reset the disposable lab database with the commands below, then complete the uniqueness test under `ride_date` as described in the assignment. Load the bad batch again and run `python publish.py` without `--baseline` to see publication blocked. Keep the required test in place for the clean run.

When the source sends a clean file:

```bash
docker compose exec db psql -U de -d bikes -f /raw/fixed_batch.sql
python publish.py
docker compose exec db psql -U de -d bikes -f /raw/check.sql
```
