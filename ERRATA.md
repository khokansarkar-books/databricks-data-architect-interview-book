# Errata

Corrections to the listings printed in *Databricks Data Architect Interview Guide*.

## January 2027 edition

No corrections so far. The files in `chapters/` match the printed listings exactly, apart from a header comment at the top of each file.

Found a problem? Open an issue with the question number (for example Q43), what you ran and the error message.

## What has been checked

| Check | Result |
| --- | --- |
| Every listing in the book is in `chapters/` | 9 of 9 |
| YAML (Q28) parses | Passed |
| JSON in the CLI command (Q33) parses | Passed |
| SQL parses with the open-source `sqlglot` Databricks dialect | Passed for Q13, Q22 (table), Q25, Q41 (schema grants), Q43 (function) and Q101 |
| Q43 `CREATE POLICY` syntax, including the constant in `USING COLUMNS` | Matches the Databricks SQL reference, December 2026 |

## What has not been tested

- None of the listings has been run in a Databricks workspace for this repository.
- `sqlglot` does not know some Databricks-only statements, so these were not parsed: `ENABLE / DISABLE / INHERIT PREDICTIVE OPTIMIZATION` (Q14), `CREATE FLOW ... AUTO CDC` (Q22), `GRANT USE CATALOG` (Q41) and `CREATE POLICY` (Q43).
- Metric view `fields:` (Q28) and ABAC `CREATE POLICY` (Q43) are newer features. Check that your workspace and runtime support them.
