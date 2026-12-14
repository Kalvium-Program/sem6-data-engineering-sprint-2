> Reference from the original starter. Run setup before the timer. **Use the two tasks in `../README.md` for submission.** Commands below may show the original lab walkthrough; do not run its baseline unless the new task requests it. Stop the current Compose lab with `docker compose down` before switching labs.

# dbt practice: rides date rule

Needs Docker Desktop (with Compose), Python 3.12 (the course pins 3.12; see `.python-version`) and Git. Everything runs on your laptop.

```bash
docker compose up -d --wait          # PostgreSQL 16 with the raw tables already loaded
python3.12 -m venv .venv          # Windows: py -3.12 -m venv .venv
source .venv/bin/activate            # Windows: .venv\Scripts\activate
pip install -r requirements.txt
export DBT_PROFILES_DIR=.            # Windows PowerShell: $env:DBT_PROFILES_DIR="."
dbt debug                            # should end with "All checks passed!"
dbt build                            # builds staging views and the analytics table
dbt show --select daily_rides_weather
```

Project map: `raw` tables -> `models/staging` (one cleaned row per source row) -> `models/analytics/daily_rides_weather` (one row per New York date).
