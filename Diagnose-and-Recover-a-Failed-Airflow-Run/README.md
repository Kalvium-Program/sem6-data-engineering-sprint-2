# 3.18 The 3 a.m. Runbook

The rides pipeline failed twice this week. The on-call engineer followed `RUNBOOK.md`, and Step 3 only says *"Rerun the DAG."* For one of the two failures, a rerun would fail the same way.

The two failures are summarised in `incident-notes.md`, and you replayed the same pattern in the lesson demo:

| Night | First failed task | Error in the log |
|---|---|---|
| Slow source | `load_raw` | `AirflowTaskTimeout` |
| Renamed column | `load_raw` | `KeyError: "load FAILED: required column(s) missing: ['rides']"` |

The source has now sent a corrected file and is responding normally again.

Work on your own. You need Python 3.12 with Airflow 3.2.2 (installed with the constraints file), a terminal and a code editor. Windows: use WSL2 Ubuntu. No Docker is needed. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

In `RUNBOOK.md`, replace the unclear **Step 3** with two cases, one per error type. For each, say what the error means, what to do, and when to rerun.

**Evidence 1: Change** shows your new Step 3.

## Task 2: Verify

Put the corrected source in place and recover twice:

```bash
python incident.py clean
python recover.py
python recover.py
```

**Evidence 2: Verify** shows both `recover.py` runs, each with:
- all four tasks `success` and `dag run` `success`,
- the trusted report with **4** rows (9, 10, 11 and 12 March),
- `duplicates: none`.

Use two captures if it does not fit on one screen.

**Explanation:** in two or three sentences, explain why "Rerun the DAG" was not enough for one of the two failures, and what `duplicates: none` after the **second** run proves.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- A timeout is about the source being slow; a missing column is about the file being wrong.
- Ask for each case: would running it again, unchanged, give a different result?
- The second `recover.py` is a replay of a night that already succeeded.
- If `recover.py` still fails, check you ran `python incident.py clean` first.
