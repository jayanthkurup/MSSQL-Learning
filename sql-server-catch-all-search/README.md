# sql-server-catch-all-search

Companion scripts for a video on the **catch-all search procedure**: one procedure with optional parameters, why it is slow, and
three ways to fix it.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 SP1 or later** (`CREATE OR ALTER`), or Azure SQL Database or Managed Instance. Everything is created in a schema
called `SearchDemo`, and the scripts only ever drop their own objects. With compatibility level 170 (SQL Server 2025, Azure SQL Database)
script `02` can read fewer pages, because the server can keep a separate plan for an empty parameter.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`. It also switches on `STATISTICS IO`, so keep using the **same window**.
3. Run `02`, and compare the logical reads of the two searches. The order of the two calls matters.
4. Run `03`, `04` and `05` in order. `05` calls the procedure from `03`.
5. Run `06` to see the compatibility level of the database.
6. Run `07` to remove the `SearchDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders.sql`](01-setup-orders.sql) | 200,000 orders and two indexes; also switches on STATISTICS IO | 2016 | 1:19 |
| [`02-catch-all.sql`](02-catch-all.sql) | one plan for two very different searches | 2016 SP1 | 1:45 |
| [`03-fix-recompile.sql`](03-fix-recompile.sql) | one line at the end | 2016 SP1 | 2:28 |
| [`04-fix-dynamic-sql.sql`](04-fix-dynamic-sql.sql) | only the conditions that are needed, with real parameters | 2016 SP1 | 3:13 |
| [`05-fix-own-path.sql`](05-fix-own-path.sql) | a small query for the most common search; needs script 03 | 2016 SP1 | 4:02 |
| [`06-compatibility-level.sql`](06-compatibility-level.sql) | read the database's compatibility level (170 on SQL Server 2025 is a comment) | 2005 | 5:56 |
| [`07-cleanup.sql`](07-cleanup.sql) | drops the demo procedures, table and schema | 2016 | 6:32 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:47 The taxi driver's route · 1:19 The demo: 200,000 orders · 1:45 The catch-all, and its shared plan · 2:28 Fix 1: OPTION (RECOMPILE) · 3:13 Fix 2: dynamic SQL · 4:02 Fix 3: a path of its own · 4:34 Which one should you use? · 5:04 Advanced: SQL Server 2025 and permissions · 5:56 Check the level; 170 on SQL Server 2025 · 6:32 Common mistakes · 7:01 Recap

## License

MIT. See [LICENSE](LICENSE).
