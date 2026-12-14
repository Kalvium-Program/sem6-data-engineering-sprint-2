# 3.9 Fix a Join That Inflates Counts

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Edit `sql/rides_weather.sql`: aggregate rides by New York date before joining, keep the latest weather version per day, and keep ride dates with no weather. Classify rainfall at or above 1 mm as wet, below as dry, and missing weather as unknown.

## Task 2: Verify

Run `docker compose exec -T db psql -U de -d bikes -f /sql/rides_weather.sql`. Verify four dates with counts 3, 4, 2 and 2 (11 total), with 4 March unknown. Explain why the baseline reported eight on 2 March rather than four.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-join-weather-starter](https://github.com/Kalvium-Program/sw-sem6-join-weather-starter/tree/a3fd061b50ffc07453670470fdc49b8b0561ced3).
