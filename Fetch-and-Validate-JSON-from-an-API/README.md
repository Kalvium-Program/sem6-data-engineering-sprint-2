# 3.4 The Bike Dashboard Is Wrong

Your team runs a live dashboard of bikes available right now. On the unchanged starter, it crashes because one station sends its bike count as text, another sends no count and a third is negative. During maintenance the feed returns an HTML 503 page, which the starter tries to read as JSON. Make the dashboard safe: count only records you can trust, name the problem with every rejected record, and fail loudly when the feed is down.

Work on your own. You need Python 3.12 with `requests`, two terminals and a code editor. Everything runs on your laptop; no internet API or key is needed. **Plan for 20 minutes after setup**, including your PDF.

## Get Started

Follow [starter setup](starter/setup.md) before the 20 minutes start. Run every command from `starter/`.

## Task 1: Change

Change only `fetch_status` and `problem_with` in `fetch_status.py`.

1. `fetch_status` uses a 5-second timeout and stops with a clear error for any 4xx or 5xx status **before** reading JSON.
2. `problem_with(station)` returns a short reason, naming the field, when `num_bikes_available` is missing, not a whole number (for example the text `"7"`) or negative. For a usable record, it returns `None`.

Do not convert `"7"` into `7`: a feed that sends the wrong type should be rejected and reported, not quietly repaired.

**Evidence 1: Change** shows both complete functions.

## Task 2: Verify

In Terminal 2, run the normal feed and then the maintenance URL:

```bash
python fetch_status.py
python fetch_status.py http://127.0.0.1:8002/gbfs-maintenance/station_status.json
```

**Evidence 2: Verify** shows both runs with:
- three `Rejected` lines, for `5329.10`, `5329.1` and `7012.03`, each with a reason,
- `Stations received: 6`, `Stations accepted: 3` and `Bikes available: 21`,
- the maintenance run ending with `HTTPError` and `503`, and no bike total.

**Explanation:** in one or two sentences, explain why the dashboard should show 21 and not include the three rejected stations.

## Submit

One readable PDF, under 2 MB, with **Evidence 1: Change**, **Evidence 2: Verify** and your explanation. Labels help the reviewer, but no marks are given for packaging. No repository link is needed.

## Hints

- `requests.get` accepts `timeout=`. One method on the response raises an error for any 4xx or 5xx status.
- `station.get("num_bikes_available")` returns `None` when the field is missing.
- `type(value) is int` rejects text and also rejects `True` and `False`.
- If you see `Connection refused`, start `api_server.py` in Terminal 1.
