<p align="center">
  <a href="https://www.amazon.com/dp/B0HTC3R7JG"><img src="docs/images/cover.jpg" width="240" alt="Databricks Data Architect Interview Guide cover"></a>
</p>

<h1 align="center">Databricks Data Architect Interview Guide</h1>
<p align="center"><b>111 Questions and Model Answers for Architect Interviews</b></p>
<p align="center">Companion code for the book by Khokan Sarkar<br>January 2027 edition · The Databricks Interview Guide Series</p>

<p align="center"><a href="https://www.amazon.com/dp/B0HTC3R7JG"><b>Paperback on Amazon</b></a></p>

## About the book

Architect interviews test judgment, not memory. This guide works through 111 Databricks architecture questions in 12 chapters, from lakehouse fundamentals to full system-design scenarios. Every answer gives you what the interviewer is really checking, a 30-second answer to say first, a deep dive with tables and diagrams, the trade-offs and alternatives, likely follow-ups, and the red flags that cost candidates the role. Questions are marked Foundation, Senior or Principal.

## What is in this repository

The book is mostly about design choices, so it has only a few code listings. All **9 listings** are here, one file each, named by question number:

| Chapter | Question | Listing |
| --- | --- | --- |
| 2 | Q13 | [Liquid clustering on a new table](chapters/ch02/q013-liquid-clustering-new-table.sql) |
| 2 | Q14 | [Predictive optimization at catalog, schema and table level](chapters/ch02/q014-predictive-optimization-levels.sql) |
| 3 | Q22 | [SCD Type 2 with AUTO CDC in a declarative pipeline](chapters/ch03/q022-scd-type-2-auto-cdc.sql) |
| 3 | Q25 | [Informational primary and foreign keys](chapters/ch03/q025-informational-keys.sql) |
| 3 | Q28 | [Metric view definition (YAML)](chapters/ch03/q028-metric-view.yaml) |
| 4 | Q33 | [Workspace-catalog bindings with the Databricks CLI](chapters/ch04/q033-workspace-catalog-bindings.sh) |
| 5 | Q41 | [Grants for analysts and a pipeline service principal](chapters/ch05/q041-catalog-and-schema-grants.sql) |
| 5 | Q43 | [ABAC column mask policy driven by a governed tag](chapters/ch05/q043-abac-column-mask-policy.sql) |
| 11 | Q101 | [Workloads whose cost grew most, month on month](chapters/ch11/q101-cost-growth-by-workload.sql) |

Corrections, if any are found, go in [`ERRATA.md`](ERRATA.md).

## What you need

- A Databricks workspace with Unity Catalog. Use a development or sandbox workspace, not production.
- Permission to create catalogs, schemas, tables, functions and policies, or an admin who can run those parts for you.
- For Q33, the [Databricks CLI](https://docs.databricks.com/aws/en/dev-tools/cli/) and account-level rights to change catalog bindings.
- For Q22, a Lakeflow Spark Declarative Pipeline: the listing goes in the pipeline's source, not in a SQL warehouse.
- For Q101, read access to the `system.billing` tables.

## How to use the listings

1. Clone the repository, or add it to your workspace as a Git folder.
2. Open the file for the question you are studying in `chapters/`.
3. Change the catalog, schema, group and workspace names to ones in your own workspace. All names in the book are fictional.
4. Run SQL files in a SQL editor or notebook, the YAML in a metric view, and the CLI commands in a terminal.

**Clean up afterwards:** drop the test tables, functions and policies you created, and set any catalog bindings back.

## Figures from the book

<p align="center"><img src="docs/images/fig-1-3-reference-architecture.png" width="720" alt="Figure 1.3 Reference architecture"><br><i>Figure 1.3 Reference architecture: five layers, one governance band, one foundation</i></p>

<p align="center"><img src="docs/images/fig-5-1-abac-column-mask.png" width="720" alt="Figure 5.1 ABAC column mask"><br><i>Figure 5.1 How an ABAC policy masks a tagged column (the Q43 listing)</i></p>

<p align="center"><img src="docs/images/fig-11-1-cost-investigation.png" width="720" alt="Figure 11.1 Cost investigation"><br><i>Figure 11.1 Investigating a cost increase in five steps (the Q101 listing)</i></p>

<p align="center"><a href="https://www.amazon.com/dp/B0HTC3R7JG"><b>Get the paperback on Amazon</b></a></p>

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/databricks-data-architect-interview/#posts): short, practical fixes for real problems

## Also in The Databricks Interview Guide Series

- **Databricks Data Engineer Interview Guide**: 111 questions with SQL and PySpark examples, from Spark fundamentals to production lakehouse design. [Kindle](https://www.amazon.com/dp/B0HV2236TZ) · [Paperback](https://www.amazon.com/dp/B0HTC71C9L)

More books by Khokan Sarkar: [search Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Databricks)

## Licence

The code in this repository is under the [MIT licence](LICENSE). The book's text, diagrams, cover and everything in `docs/images` are © Khokan Sarkar, all rights reserved.

Databricks is a trademark of its owner. This is an independent project, not affiliated with or endorsed by Databricks.
