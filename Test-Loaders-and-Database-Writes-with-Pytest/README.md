# 3.19 The Ride That Became Zero Minutes

A partner sent a ride file where one `ride_minutes` value was blank. The loader quietly turned it into `0`, so the station's average ride time dropped and nobody noticed. An explicit `0` is a real value; a blank is a missing measurement.

The starter has two parser tests (a good file and an explicit zero) and two PostgreSQL tests (identical replay and a changed value). You write one more parser test, prove it fails on the current loader, then fix the loader.

Work on your own. You need Docker Desktop with Compose, Python 3.12 with `pytest` and `psycopg`, a terminal and a code editor. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

1. In `tests/test_parser.py`, add one test: parsing `missing_measure.csv` must raise `ValueError` mentioning `ride_minutes`. Keep both supplied tests.
2. Run the parser tests **before** changing the loader, and keep that red output:

   ```bash
   python -m pytest -q --tb=short tests/test_parser.py
   ```

3. In `loader.py`, reject a blank or missing `ride_minutes` before `int()`. An explicit `0` must still load. Do not change fixtures or supplied tests.

**Evidence 1: Change** shows the red run (`DID NOT RAISE` on your new test, the two supplied tests passing), your new test and your loader change.

## Task 2: Verify

Rerun the parser tests, then the full suite:

```bash
python -m pytest -q --tb=short tests/test_parser.py
python -m pytest -v
```

**Evidence 2: Verify** shows:
- `3 passed` for the parser tests,
- `5 passed` for the full suite, including both database tests, with no skips.

**Explanation:** in two or three sentences, state the exact rows the database tests expect after an identical replay and after a new duration for the same station, and why a row count alone cannot tell those outcomes apart.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- `pytest.raises(ValueError, match="ride_minutes")` checks both the error type and its message.
- The starter turns a blank into `"0"` before `int()`. Check the text first.
- `"0"` is not empty, so it passes a blank check.
- If both database tests are skipped or error, check that the container is up and `LAB_DATABASE_URL` is set in this terminal.
