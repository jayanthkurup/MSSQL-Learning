# sql-server-running-totals-window-functions

Companion scripts for a video on **running totals in SQL Server with window functions**:
`SUM() OVER (ORDER BY … ROWS UNBOUNDED PRECEDING)`, per-group totals with `PARTITION BY`,
3-row moving averages, and the default-`RANGE` gotcha. They're for anyone who writes T-SQL
reports and wants to follow along with the video, one script per chapter.

Watch the video: https://youtu.be/90jUHzc1pIA

## Requirements

SQL Server 2012 or later, or Azure SQL (Azure SQL Database or Azure SQL Managed Instance).
The demo uses a 6-row temp table, so no database setup is needed and nothing is left behind.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to any database.
2. Run `01-setup-sample-data.sql`.
3. In **the same query window**, run the other scripts in order. Paste each one in, or replace the
   window's contents. `#Sales` is a session temp table, so a new tab or connection won't see it.
   Run `01` again there if you need it in another session.
4. Each script lists its expected results in a comment, so you can check your output.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-sample-data.sql`](01-setup-sample-data.sql) | The `#Sales` demo table (6 rows, East/West) | 2008 (series: 2012) | 1:14 |
| [`02-old-way-correlated-subquery.sql`](02-old-way-correlated-subquery.sql) | The old way: correlated subquery | any | 1:39 |
| [`03-running-total.sql`](03-running-total.sql) | `SUM() OVER (ORDER BY … ROWS UNBOUNDED PRECEDING)` | 2012 | 2:58 |
| [`04-running-total-by-region.sql`](04-running-total-by-region.sql) | Running total per group with `PARTITION BY` | 2012 | 3:29 |
| [`05-moving-average.sql`](05-moving-average.sql) | 3-row moving average, `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW` | 2012 | 3:52 |
| [`06-rows-vs-range.sql`](06-rows-vs-range.sql) | Gotcha: default `RANGE` frame vs explicit `ROWS` | 2012 | 4:25 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:46 A bank statement: the running balance · 1:14 The demo table (#Sales) · 1:39 The old way: a correlated subquery · 2:13 The syntax, one piece at a time · 2:58 A running total · 3:29 A running total per region · 3:52 A 3-row moving average · 4:25 The trap: the default RANGE frame · 5:07 Advanced: ROWS vs RANGE frames · 6:00 Advanced: performance and the Sort · 6:43 Advanced: ties, NULLs and versions · 7:30 Common mistakes · 8:03 Recap

## License

MIT. See the [repository LICENSE](../LICENSE).
