#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/check.sql
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/bad_batch.sql
if output=$(python publish.py); then
    printf '%s\n' "$output"
    echo 'Unexpected publication: stop and inspect the gate' >&2
    exit 1
fi
printf '%s\n' "$output"
if ! grep -Eq 'BLOCKED by:.*unique_daily_rides_ride_date' <<< "$output"; then
    echo 'Expected the duplicate-date test to block publication. Check setup and test results.' >&2
    exit 1
fi
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/check.sql
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/fixed_batch.sql
python publish.py
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U de -d bikes -f /raw/check.sql
