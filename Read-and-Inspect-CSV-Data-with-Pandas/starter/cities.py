"""Load the partner city report with Pandas and check it before anyone uses it."""
import sys

import pandas as pd

path = sys.argv[1] if len(sys.argv) > 1 else "data/cities_week1.csv"

# TODO: read the file so every value keeps its meaning. See the assignment.
df = pd.read_csv(path)

print(df)
print()
print(df.dtypes)
print()
print("Missing country codes:", df["country_code"].isna().sum())
print("Missing rides:", df["rides"].isna().sum())
print("Zero rides:", (df["rides"] == 0).sum())
