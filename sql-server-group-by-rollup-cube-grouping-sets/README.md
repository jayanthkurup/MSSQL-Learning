# sql-server-group-by-rollup-cube-grouping-sets

Companion scripts for a video on **grouping and totals in SQL Server**:
`SELECT`, `WHERE`, `GROUP BY` and `HAVING`, then subtotals and grand totals with
`ROLLUP`, `CUBE` and `GROUPING SETS`, and labelling total rows with `GROUPING()` /
`GROUPING_ID()`. One script per chapter, for anyone who writes T-SQL reports.

Watch the video: https://youtu.be/vwP_i-dO388

## Requirements

SQL Server 2008 or later, or Azure SQL (Azure SQL Database or Azure SQL Managed Instance).
The demo uses a 9-row temp table, so no database setup is needed and nothing is left behind.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to any database.
2. Run `01-setup-sample-data.sql`.
3. In **the same query window**, run the other scripts in order. `#Sales` is a session temp
   table, so a new tab or connection won't see it. Run `01` again there if you need it.
4. Each script lists its expected results in a comment, so you can check your output.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-sample-data.sql`](01-setup-sample-data.sql) | the demo table #Sales: 9 sales, 2 regions, 2 products, 2024-2025 | 2008 | 1:30 |
| [`02-select-where.sql`](02-select-where.sql) | SELECT + WHERE with a half-open date range (2025 only) | 2008 | 2:00 |
| [`03-group-by.sql`](03-group-by.sql) | GROUP BY Region, Product with COUNT(*) and SUM() | any | 2:37 |
| [`04-having.sql`](04-having.sql) | HAVING filters groups; WHERE filters rows | any | 3:05 |
| [`05-rollup.sql`](05-rollup.sql) | GROUP BY ROLLUP: per-region subtotals + grand total | 2008 | 3:32 |
| [`06-cube.sql`](06-cube.sql) | GROUP BY CUBE: every combination, adds per-product totals | 2008 | 4:02 |
| [`07-grouping-sets.sql`](07-grouping-sets.sql) | GROUP BY GROUPING SETS: only the totals you list | 2008 | 4:28 |
| [`08-grouping-labels.sql`](08-grouping-labels.sql) | GROUPING() / GROUPING_ID() to label total rows | 2008 | 4:49 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:37 An expense report: lines, subtotals, a total · 1:01 How SQL Server processes a query · 1:30 The demo table (#Sales) · 2:00 WHERE with a half-open date range · 2:37 GROUP BY: one row per group · 3:05 HAVING: filter the groups · 3:32 ROLLUP: subtotals and a grand total · 4:02 CUBE: every combination · 4:28 GROUPING SETS: only the totals you list · 4:49 The trap: which NULL is a total? · 5:31 Advanced: ROLLUP and CUBE as grouping sets · 6:16 Advanced: performance (real plans) · 6:55 Advanced: versions and WITH ROLLUP · 7:19 Common mistakes · 7:56 Recap

## License

MIT. See [LICENSE](LICENSE).
