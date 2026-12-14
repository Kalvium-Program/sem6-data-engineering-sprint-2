# Semester 6 Sprint 2: Data Engineering and Analytics

**Draft for review.** One repository for the 15 practical assignments. The planned quiz conversions (3.8, 3.11 and 3.13) are not practical folders. Follow the published assessment until these drafts are approved.

Fork once, clone once, and open the LU folder from the list below. Each lab starts independently in its own `starter/`. Prepare tools, packages and fixtures before the assignment timer: Python 3.12 where required, WSL2 Ubuntu on Windows for shell/Docker labs, and Airflow 3.2.2 with the starter constraints for 3.16 and 3.18. 3.9 is SQL-only and 3.16 does not require Docker.

**Run one lab stack at a time.** Some starters intentionally reuse loopback ports. Stop the current lab from its own `starter/` using `docker compose down` before starting another. Do not delete shared volumes or point a lab at a shared database. Use a fresh terminal per lab or clear the previous lab's environment settings. This repo runs no root GitHub Actions workflows; 3.20 uses supplied official hosted evidence.

Every assignment has **Change** and **Verify**. Aim for 8 minutes to change, 9 to verify and 3 to package one PDF. This is a planning target, not verified classroom timing. Some exercises still use the original starter scaffolding and need a timed pilot before release.

| LU | Assignment |
|---|---|
| 3.2 | [Turn Source Records into Python Data](Turn-Source-Records-into-Python-Data/README.md) |
| 3.3 | [Read and Inspect CSV Data with Pandas](Read-and-Inspect-CSV-Data-with-Pandas/README.md) |
| 3.4 | [Fetch and Validate JSON from an API](Fetch-and-Validate-JSON-from-an-API/README.md) |
| 3.5 | [Make a Loader Testable](Make-a-Loader-Testable/README.md) |
| 3.7 | [Land Two Sources in PostgreSQL](Land-Two-Sources-in-PostgreSQL/README.md) |
| 3.9 | [Fix a Join That Inflates Counts](Fix-a-Join-That-Inflates-Counts/README.md) |
| 3.10 | [Change a Staging Model with dbt Core](Change-a-Staging-Model-with-dbt-Core/README.md) |
| 3.12 | [Choose One Record per Key in dbt Staging](Choose-One-Record-per-Key-in-dbt-Staging/README.md) |
| 3.14 | [Load New Data and Backfill a Corrected Date](Load-New-Data-and-Backfill-a-Corrected-Date/README.md) |
| 3.15 | [Block Untrusted Data Before Publication](Block-Untrusted-Data-Before-Publication/README.md) |
| 3.16 | [Schedule a Pipeline with Airflow](Schedule-a-Pipeline-with-Airflow/README.md) |
| 3.18 | [Diagnose and Recover a Failed Airflow Run](Diagnose-and-Recover-a-Failed-Airflow-Run/README.md) |
| 3.19 | [Test Loaders and Database Writes with Pytest](Test-Loaders-and-Database-Writes-with-Pytest/README.md) |
| 3.20 | [Check Data Pipeline Changes in GitHub Actions](Check-Data-Pipeline-Changes-in-GitHub-Actions/README.md) |
| 3.22 | [Build a Metabase Dashboard People Can Trust](Build-a-Metabase-Dashboard-People-Can-Trust/README.md) |
