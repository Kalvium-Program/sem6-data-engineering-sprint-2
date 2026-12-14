#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
dbt build
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/new_day_0312.sql
dbt build
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/check.sql
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/correction_0311.sql
dbt build --vars '{start_date: "2026-03-11", end_date: "2026-03-12"}'
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/check.sql
