#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
dbt build
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/check.sql
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/reshuffle.sql
dbt build
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/check.sql
