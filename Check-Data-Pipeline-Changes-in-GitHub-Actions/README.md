# 3.20 Find the Extra Station Row

The rides export feeds a station dashboard, and staging must keep **one row per station**. The same Pytest and dbt checks run locally and in the repository's GitHub Actions workflow. A manual hosted run on the untouched starter failed in the dbt step; the [official log](https://raw.githubusercontent.com/Kalvium-Program/sw-sem6-data-engineering-orientation/main/lu3-20/rides-hosted-failure.txt) is from [this run](https://github.com/Kalvium-Program/sw-sem6-fixture-ci-rides-starter/actions/runs/47319437348).

You reproduce that failure locally, fix the model, and connect your local result to the hosted log. No pull request, push or runner wait is required.

Work on your own. You need Docker Desktop with Compose, Python 3.12 with `pytest` and dbt Core, a terminal and a code editor. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

1. Before editing, run both checks and keep the red output:

   ```bash
   python -m pytest -q
   dbt build --profiles-dir .
   ```

   Expect Pytest `2 passed` and dbt `PASS=4 ERROR=2`, failing `unique_stg_rides_station_id` and `assert_stg_rides_matches_seed`.
2. Edit only `models/stg_rides.sql` so each station appears once, keeping every station and its original `rides`, including zero. Leave the seed, tests and workflow unchanged.

**Evidence 1: Change** shows the local red run and your model change (`git diff -- models/stg_rides.sql` is the most compact view).

## Task 2: Verify

Rerun both checks:

```bash
python -m pytest -q
dbt build --profiles-dir .
```

Then open the official hosted log linked above.

**Evidence 2: Verify** shows:
- your local green run: Pytest `2 passed` and dbt `PASS=6 ERROR=0`,
- the hosted log's dbt step, labelled **Supplied hosted log (baseline)**.

**Explanation:** in two or three sentences, name the failing hosted step and both failed tests, explain where the extra row came from, and say why the hosted log is evidence of the baseline failure but not proof that your fix passed in CI.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- Read the starter model. How many times can `ST-01` reach the output?
- The seed comparison fails if you drop or change a station, so deleting rows will not pass.
- dbt's `PASS=6` counts the seed and the model as well as the four tests.
- A run only proves the commit it tested.
