# 3.3 The Partner City Report

A bike-share partner sends a weekly report of rides by city. On the unchanged starter, Pandas reads Windhoek's country code `NA` (Namibia) as missing, and station codes such as `00412` lose their zeros. Load the report so every value keeps its real meaning, then prove it on both weekly files.

In this report, `NA` in `country_code` is Namibia. An empty `rides` cell or `N/A` in `rides` means the partner did not send a count. `0` in `rides` is a real count of zero.

Work on your own. You need Python 3.12 with pandas 3, a terminal and a code editor. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

Change only the `read_csv` call in `cities.py`. After your change:

1. `country_code` and `station_code` are text columns that keep exact values, including `NA` and `00412`.
2. `rides` is a whole-number column that can hold missing values.
3. Only an empty `rides` cell and `N/A` count as missing. No other value in any column is treated as missing.

Do not edit the CSV files.

**Evidence 1: Change** shows your complete `read_csv` call.

## Task 2: Verify

Run both files:

```bash
python cities.py data/cities_week1.csv
python cities.py data/cities_week2.csv
```

**Evidence 2: Verify** shows both runs with:
- Windhoek with country code `NA`, and station codes `00412`, `01107` and `00093`,
- `country_code` and `station_code` as text (`string` or `str`), and `rides` as `Int64`,
- week 1: `Missing country codes: 0`, `Missing rides: 1` and `Zero rides: 1`,
- week 2: Pune's rides as `<NA>`, with `Missing rides: 1`.

Use two captures if both runs do not fit on one screen.

**Explanation:** in one or two sentences, explain the difference between `0` and `<NA>` in `rides`.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- `dtype` takes a dictionary of column names and types. `"Int64"` (capital I) allows gaps.
- Pandas has a built-in list of words that mean missing, and `NA` is on it. One setting switches that list off; another names your own missing values.
- If you see `ModuleNotFoundError`, activate `.venv` first.
