"""Wire the ride-loading steps together without running them on import."""
import argparse
import csv
import io
from pathlib import Path

import requests

DEFAULT_SOURCE = "http://127.0.0.1:8004/rides.csv"
REQUIRED = {"ride_id", "started_at", "member_type"}


def read_source(source):
    if source.startswith(("http://", "https://")):
        response = requests.get(source, timeout=5)
        response.raise_for_status()
        return response.text
    return Path(source).read_text(encoding="utf-8")


def parse_rides(text):
    reader = csv.DictReader(io.StringIO(text))
    # TODO: Check the required headers before returning any rows.
    return list(reader)


def select_day(rows, day):
    return [row for row in rows if row["started_at"].startswith(day)]


def write_rows(rows, out_path):
    with open(out_path, "a", newline="", encoding="utf-8") as out:
        writer = csv.writer(out)
        for row in rows:
            writer.writerow([row["ride_id"], row["started_at"], row["member_type"]])


def run(source, day, out_path):
    # TODO: Call read, parse, select and write in order.
    raise NotImplementedError("Wire the loader steps together")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", default=DEFAULT_SOURCE)
    parser.add_argument("--date", default="2026-03-02")
    parser.add_argument("--out", default="warehouse/rides.csv")
    args = parser.parse_args()
    run(args.source, args.date, args.out)
