# 3.5 Make a Loader Testable

**Draft. Target: 20 minutes after setup, including evidence.** From your one Sprint 2 clone, open this folder and follow [starter setup](starter/setup.md) before starting. Run the commands in `starter/`. Use only lab fixtures.

## Task 1: Change

Complete the two TODOs in `load_rides.py`. In `parse_rides`, reject missing required headers with a `ValueError` naming the missing columns. In `run`, connect the supplied read, parse, select and write steps in that order. Keep the CLI under `if __name__ == "__main__":`.

## Task 2: Verify

Run `python check_fixtures.py` without editing the checker. Show that the local good fixture sends T-2 and T-3 to the writer, while the renamed header reports missing `started_at` and makes zero writer calls. Explain why importing the loader must not perform I/O.

**Submit:** One readable PDF with **Change** and **Verify**. Show the relevant change and the required outputs with a short explanation. Extra captures are only needed for readability.

Starter snapshot: [sw-sem6-loader-rides-starter](https://github.com/Kalvium-Program/sw-sem6-loader-rides-starter/tree/7b94378e4483cf8914b73df2a830b3a179bd575f).
