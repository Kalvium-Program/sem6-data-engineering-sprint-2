# 3.7 Who Loaded Ride R-1042?

Every morning your team lands two inputs in PostgreSQL: the trip file and a saved snapshot of the station status feed. Finance found ride `R-1042` twice in a report and asked: "Where did each copy come from?" Nobody could answer, because the starter builds SQL from strings and stores no lineage. It also crashes on the station `St. Peter's University`.

Work on your own. You need Docker Desktop with Compose, Python 3.12 with `psycopg`, a terminal and a code editor. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

Change only `load_rides` and `load_status` in `load_raw.py`:

1. Replace every f-string insert with `%s` placeholders and a tuple of values. Send the station record as `Jsonb(station)` (from `psycopg.types.json`).
2. Fill the lineage columns for every row: `source_file` as `source_name(path)`, `source_line` as `reader.line_num` (rides), `source_path` such as `data.stations[1]` (stations), `source_sha256` as `file_sha256(path)`, and `run_id`.
3. Keep source values exactly as sent. Do not remove the duplicate `R-1042`.

**Evidence 1: Change** shows both completed functions.

## Task 2: Verify

Start from an empty database and run the loader **once**:

```bash
docker compose down -v
docker compose up -d --wait
python load_raw.py
docker compose exec -T db psql -U de -d bikes -f /sql/trace.sql
```

**Evidence 2: Verify** shows:
- file rows vs loaded rows: `6` and `6` for rides, `4` and `4` for stations,
- rows per source: `rides` 6 and `station_status` 4, each with its file, fingerprint and run ID,
- two `R-1042` rows from lines `4` and `7` with different `ended_at`, the same fingerprint and the same run ID,
- station `JC009` with `source_path` `data.stations[1]`.

Use two captures if it does not fit on one screen.

**Explanation:** in two or three sentences, answer Finance: did every record land, where did each copy of `R-1042` come from, and why does raw keep both?

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- `conn.execute(sql, (a, b, c))`: one `%s` per value, never inside quotes.
- `reader.line_num` is the file line of the row just read; the header is line 1.
- `enumerate(stations)` gives the position for `data.stations[i]`.
- If the trace shows two run IDs per source, you ran the loader twice. Reset with `docker compose down -v` and run it once.
