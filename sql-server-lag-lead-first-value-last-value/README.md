# sql-server-lag-lead-first-value-last-value

Companion scripts for an 11-minute video on **LAG and LEAD in SQL Server**: comparing a row
with its neighbours, told through a heart-rate monitor that compares every beat with the one
before. Month-over-month sales change, the days between a customer's orders, customers who
came back within 30 days, FIRST_VALUE, the LAST_VALUE default-frame gotcha, and (for
experienced viewers) frames, performance, edge cases and IGNORE NULLS.

Watch the video: https://youtu.be/3j1R71hIFVU

## Requirements

LAG, LEAD, FIRST_VALUE and LAST_VALUE need **SQL Server 2012 or later**, or Azure SQL
(Azure SQL Database or Azure SQL Managed Instance). `09-ignore-nulls.sql` uses `IGNORE NULLS`,
which needs **SQL Server 2022** (or Azure SQL).

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to any database.
2. Run `01-setup-demo-tables.sql`.
3. In **the same query window**, run `02` to `08` in any order. The demo tables are session
   temp tables, so a new tab or connection won't see them. Run `01` again there if you need it.
4. `09` stands alone (SQL Server 2022+).

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-demo-tables.sql`](01-setup-demo-tables.sql) | the demo tables #MonthlySales (6 months) and #Orders (2 customers) | 2008 | 1:34 |
| [`02-old-way-self-join.sql`](02-old-way-self-join.sql) | the pre-2012 way: join the table to itself to get the previous month | 2008 | 1:07 |
| [`03-lag-month-over-month.sql`](03-lag-month-over-month.sql) | LAG: the previous month's amount and the change | 2012 | 2:58 |
| [`04-lag-offset-default-lead.sql`](04-lag-offset-default-lead.sql) | LAG's offset and default, LEAD, and percent change | 2012 | 3:33 |
| [`05-days-between-orders.sql`](05-days-between-orders.sql) | PARTITION BY: days since each customer's previous order | 2012 | 4:07 |
| [`06-back-within-30-days.sql`](06-back-within-30-days.sql) | use case: customers who came back within 30 days (filter in a CTE) | 2012 | 4:41 |
| [`07-first-value.sql`](07-first-value.sql) | FIRST_VALUE: growth since January | 2012 | 5:22 |
| [`08-last-value-gotcha.sql`](08-last-value-gotcha.sql) | gotcha: LAST_VALUE's default frame, and the ROWS BETWEEN fix | 2012 | 5:53 |
| [`09-ignore-nulls.sql`](09-ignore-nulls.sql) | SQL Server 2022: IGNORE NULLS in LAG and LAST_VALUE (fill a missing reading) | 2022 | 9:38 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:42 A heart-rate monitor: LAG and LEAD · 1:07 The old way: a self-join · 1:34 Demo tables (#MonthlySales, #Orders) · 2:05 The syntax, one piece at a time · 2:58 LAG: month-over-month change · 3:33 Offset, default, LEAD and percent change · 4:07 PARTITION BY: days between orders · 4:41 Use case: back within 30 days (CTE) · 5:22 FIRST_VALUE: growth since January · 5:53 The LAST_VALUE trap and the fix · 6:59 Advanced: frames, RANGE vs ROWS · 7:58 Advanced: performance and the Sort · 8:52 Advanced: NULLs, gaps and ties · 9:38 Advanced: versions and IGNORE NULLS · 10:14 Common mistakes · 10:54 Recap

## License

MIT. See [LICENSE](LICENSE).
