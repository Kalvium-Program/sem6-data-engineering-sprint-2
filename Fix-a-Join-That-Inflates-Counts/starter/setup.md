> Reference from the original starter. Run setup before the timer. **Use the two tasks in `../README.md` for submission.** Commands below may show the original lab walkthrough; do not run its baseline unless the new task requests it. Stop the current Compose lab with `docker compose down` before switching labs.

# SQL practice: rides and weather join

Needs Docker Desktop (with Compose) and Git. No Python is needed today.

```bash
docker compose up -d --wait          # PostgreSQL 16 on localhost:5432, tables and fixture rows loaded
docker compose exec db psql -U de -d bikes
```

Run a query file from your shell:

```bash
docker compose exec db psql -U de -d bikes -f /sql/rides_weather.sql
docker compose exec db psql -U de -d bikes -f /sql/check_grain.sql
```

The `sql/` folder is mounted into the container, so edits on your laptop are used at once.