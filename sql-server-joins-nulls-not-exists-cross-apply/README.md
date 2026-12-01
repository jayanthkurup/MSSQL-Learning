# sql-server-joins-nulls-not-exists-cross-apply

Companion scripts for a video on **JOINs, NULLs and missing rows in SQL Server**,
told through a wedding seating chart: 7 guests, 4 tables, 2 guests not seated yet and one
empty table. INNER, LEFT and FULL joins; the anti-join with NOT EXISTS; two classic traps
(NOT IN with a NULL, and a WHERE filter that undoes a LEFT JOIN); and CROSS APPLY for the top
row per group.

Watch the video: https://youtu.be/rsavwE2Dem4

## Requirements

The joins and NOT EXISTS work in every version; CROSS APPLY and OUTER APPLY need SQL Server
2005. The setup script uses the `date` type and a multi-row `INSERT ... VALUES`, so run the set
on **SQL Server 2008 or later**, or Azure SQL (Azure SQL Database or Azure SQL Managed Instance).

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to any database.
2. Run `01-setup-seating-chart.sql`.
3. In **the same query window**, run `02` to `08` in any order. The demo tables are session
   temp tables, so a new tab or connection won't see them. Run `01` again there if you need it.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-seating-chart.sql`](01-setup-seating-chart.sql) | the demo tables #Tables (4 tables) and #Guests (7 guests, 2 not seated) | 2008 | 1:20 |
| [`02-inner-join.sql`](02-inner-join.sql) | INNER JOIN: only guests who have a table | 2008 | 2:31 |
| [`03-left-join.sql`](03-left-join.sql) | LEFT JOIN: every guest, seated or not | 2008 | 2:58 |
| [`04-full-join.sql`](04-full-join.sql) | FULL JOIN: every guest and every table | 2008 | 3:20 |
| [`05-anti-join-not-exists.sql`](05-anti-join-not-exists.sql) | anti-join: empty tables with NOT EXISTS, and with LEFT JOIN ... IS NULL | 2008 | 3:39 |
| [`06-not-in-null-gotcha.sql`](06-not-in-null-gotcha.sql) | gotcha: NOT IN returns no rows when the subquery holds a NULL, and the fix | 2008 | 4:04 |
| [`07-left-join-where-gotcha.sql`](07-left-join-where-gotcha.sql) | gotcha: a WHERE filter on the right table turns a LEFT JOIN into an inner join | 2008 | 5:02 |
| [`08-cross-apply-top-1-per-group.sql`](08-cross-apply-top-1-per-group.sql) | CROSS APPLY and OUTER APPLY: the first reply at each table | 2005 | 5:58 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:48 A wedding seating chart · 1:20 The demo tables · 1:51 Three joins: which rows survive? · 2:31 INNER JOIN: only the matches · 2:58 LEFT JOIN: every guest · 3:20 FULL JOIN: everything · 3:39 Anti-join: NOT EXISTS · 4:04 Trap 1: NOT IN with a NULL · 5:02 Trap 2: WHERE undoes a LEFT JOIN · 5:33 The fix: the condition in ON · 5:58 CROSS APPLY: top 1 per group · 6:27 Advanced: APPLY, ON vs WHERE, NULLs · 7:11 Advanced: versions · 7:35 Common mistakes · 8:08 Recap

## License

MIT. See [LICENSE](LICENSE).
