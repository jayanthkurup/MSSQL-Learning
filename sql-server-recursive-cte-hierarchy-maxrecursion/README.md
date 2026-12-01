# sql-server-recursive-cte-hierarchy-maxrecursion

Companion scripts for a video on **recursive CTEs in SQL Server**: walking a
hierarchy in one query, told through a small company's org chart. Walk down the tree (the whole
org chart with a level and a path), walk up it (everyone a developer reports to), generate a
calendar with no loop, and handle the two gotchas: the default MAXRECURSION limit of 100, and a
cycle in the data.

Watch the video: https://youtu.be/1JRGqbVTNPc

## Requirements

Recursive CTEs and `OPTION (MAXRECURSION)` need SQL Server 2005. The scripts use the `date` type
and a multi-row `INSERT ... VALUES`, so run them on **SQL Server 2008 or later**, or Azure SQL
(Azure SQL Database or Azure SQL Managed Instance).

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to any database.
2. Run `01-setup-employees.sql`.
3. In **the same query window**, run `02`, `03` and `05`. `#Employees` is a session temp table,
   so a new tab or connection won't see it. `05` breaks the data on purpose and puts it back.
4. `04` stands alone.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-employees.sql`](01-setup-employees.sql) | the demo table #Employees: 7 people, 4 levels | 2008 | 1:16 |
| [`02-walk-down-org-chart.sql`](02-walk-down-org-chart.sql) | walk down the tree: the whole org chart with Level and Path | 2005 | 2:29 |
| [`03-walk-up-reporting-chain.sql`](03-walk-up-reporting-chain.sql) | walk up the tree: everyone Nina reports to | 2005 | 3:02 |
| [`04-calendar-maxrecursion.sql`](04-calendar-maxrecursion.sql) | a calendar for 2024 with no loop, and OPTION (MAXRECURSION) | 2008 | 3:30 |
| [`05-cycle-detection.sql`](05-cycle-detection.sql) | gotcha: a cycle in the data, and how to detect it with a path | 2005 | 4:02 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:45 An org chart · 1:16 The demo table · 1:44 The shape of a recursive query · 2:29 Walk down the tree · 3:02 Walk up the tree · 3:30 A calendar, and MAXRECURSION · 4:02 The trap: a cycle (error 530) · 4:36 Detect the cycle · 5:29 Advanced: the rules · 6:17 Advanced: performance · 6:53 Advanced: versions · 7:14 Common mistakes · 7:52 Recap

## License

MIT. See [LICENSE](LICENSE).
