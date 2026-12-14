"""Turn raw ride rows into clean Python records."""
import csv
import sys


def load_rows(path):
    """Read a CSV file. Every value arrives as text."""
    with open(path, newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def normalize_ride(row):
    # TODO: fix this function. See the assignment for what each field must become.
    return {
        "ride_id": int(row["ride_id"]),
        "ride_date": row["started_at"],
        "duration_sec": row["duration_sec"],
    }


if __name__ == "__main__":
    path = sys.argv[1] if len(sys.argv) > 1 else "data/rides_week1.csv"
    for row in load_rows(path):
        print(normalize_ride(row))
