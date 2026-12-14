# 3.2 Clean the Ride Records

A teammate wrote a quick loader for the bike ride files. It turns `000123` into `123`, so the ride can no longer be matched to the source, and it crashes on week 2 at `A00981`. Fix the loader so every field gets the right type, then prove it on both files.

Work on your own. You need Python 3.12, a terminal and a code editor. No packages are needed. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

Edit only `normalize_ride` in `rides.py`. It must return:

1. `ride_id` exactly as it appears in the file, including leading zeros and letters.
2. `ride_date` as the ISO date only, such as `2026-03-01`. Use a date function that checks the value, such as `datetime.fromisoformat`. It must work for both `2026-03-01 08:15:00` and `2026-03-08T07:05:00`.
3. `duration_sec` as a whole number.

**Evidence 1: Change** shows the complete `normalize_ride` function, plus the `datetime` import if you added one.

## Task 2: Verify

Run both files in one terminal:

```bash
python rides.py data/rides_week1.csv
python rides.py data/rides_week2.csv
```

**Evidence 2: Verify** shows both runs with:
- week 1: `'ride_id': '000123'`, `'ride_date': '2026-03-01'` and `'duration_sec': 540` (no quotes on 540),
- week 2: `'ride_id': 'A00981'`, `'ride_date': '2026-03-08'` and no error.

**Explanation:** in one or two sentences, explain why `ride_id` must stay text.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- Every value from `csv.DictReader` is already a string. Sometimes the right fix is to stop converting.
- After `datetime.fromisoformat(...)`, `.date().isoformat()` gives the date part as text.
- If you see `FileNotFoundError`, run the command from the `starter` folder.
