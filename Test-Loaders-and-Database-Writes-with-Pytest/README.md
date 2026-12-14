# 3.19 Test Loaders and Database Writes with Pytest

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Add a regression test for the supplied blank-duration fixture. Run `python -m pytest -q --tb=short tests/test_parser.py` and capture the intended failure before changing the loader. Fix blank handling in `loader.py` without rejecting explicit zero.

## Task 2: Verify

Run `python -m pytest -v`. Show five passing tests including both PostgreSQL tests, with no skips. Explain the difference between identical replay and an updated duration for the same station.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-pytest-rides-starter](https://github.com/Kalvium-Program/sw-sem6-pytest-rides-starter/tree/eecf098f5788eae075c2564f201f831ca5bedac7).
