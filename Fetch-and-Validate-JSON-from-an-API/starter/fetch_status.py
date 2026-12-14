"""Fetch live station status from the practice API and count available bikes."""
import sys

import requests

URL = sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:8002/gbfs/station_status.json"


def fetch_status(url):
    # TODO (Task 2): make this safe. See the assignment.
    response = requests.get(url)
    return response.json()


def problem_with(station):
    """Return None if the station record is usable, or a short reason if it is not."""
    # TODO (Task 2): check the record. See the assignment.
    return None


if __name__ == "__main__":
    feed = fetch_status(URL)
    stations = feed["data"]["stations"]
    good = []
    for station in stations:
        reason = problem_with(station)
        if reason:
            print("Rejected", station.get("station_id"), "-", reason)
        else:
            good.append(station)
    print("Stations received:", len(stations))
    print("Stations accepted:", len(good))
    print("Bikes available:", sum(s["num_bikes_available"] for s in good))
