# 3.5 The Day of Missing Rides

Last week, the operator renamed `started_at` to `start_time` in the ride export. The loader kept running, reported no errors and loaded **zero rides** for that day. Your lead wants the loader testable on local files with the network off, and proof that a broken file never reaches the warehouse.

The starter is already split into `read_source`, `parse_rides`, `select_day`, `write_rows` and `run`, with the command line inside `if __name__ == "__main__":`. Two pieces are missing, marked `TODO`.

Work on your own. You need Python 3.12 with `requests`, a terminal and a code editor. No internet API or second terminal is needed. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

Complete the two `TODO`s in `load_rides.py`:

1. **`parse_rides(text)`:** before returning any rows, raise `ValueError` naming every column from `REQUIRED` (`ride_id`, `started_at`, `member_type`) that is missing from the header.
2. **`run(source, day, out_path)`:** call the steps in order (read, parse, select, write) and return the selected rows.

Change nothing else.

**Evidence 1: Change** shows your completed `parse_rides` and `run`.

## Task 2: Verify

Run the supplied check:

```bash
python check_fixtures.py
```

**Evidence 2: Verify** shows:
- `writer received: ['T-2', 'T-3']`,
- `loader stopped: missing required column(s): started_at`,
- `writer calls for the broken file: 0`,
- `RESULT: PASS`.

**Explanation:** in one or two sentences, explain how this output proves the renamed file never reaches the warehouse, and why that prevents another day of missing rides.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- `reader.fieldnames` holds the header names. Compare them with `REQUIRED`.
- Check the header before `list(reader)` returns any row.
- `run` can be one line: `select_day(parse_rides(read_source(source)), day)`, then write and return.
- If you see `FileNotFoundError`, run the check from the `starter` folder.
