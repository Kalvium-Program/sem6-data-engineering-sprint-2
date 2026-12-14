# 3.3 Read and Inspect CSV Data with Pandas

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Edit only `pd.read_csv` in `cities.py`. Keep codes as text, treat only blank or `N/A` in `rides` as missing, and use nullable integer rides.

## Task 2: Verify

Run `python cities.py data/cities_week1.csv` and `python cities.py data/cities_week2.csv`. Show Windhoek `NA`, the leading-zero station codes, week-one missing and zero ride counts of one each, and Pune missing in week two. Explain why zero differs from missing.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-pandas-cities-starter](https://github.com/Kalvium-Program/sw-sem6-pandas-cities-starter/tree/92d2a0324405cc60537901ac63c30c27dc6d22aa).
