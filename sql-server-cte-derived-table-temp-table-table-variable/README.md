# sql-server-cte-derived-table-temp-table-table-variable

Companion scripts for a video on **four ways to hold an intermediate result in SQL Server**: a
derived table, a CTE, a temp table and a table variable, run on the same 100,000 orders. They show
that a CTE used twice runs twice, that a temp table is read as often as you like after one pass,
and what SQL Server estimates for a table variable, with and without SQL Server 2019's table
variable deferred compilation.

Watch the video: https://youtu.be/TD7IEKrQwec

## Requirements

**SQL Server 2016 SP1 or later** (`CREATE OR ALTER`, in `05`), or Azure SQL Database or Managed Instance.
The query hint in `05` needs **SQL Server 2019 or later**: on older versions leave the hint out
(without a recompile they estimate 1 row for a table variable). Everything is created in a schema called
`HoldDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Turn on **Include Actual Execution Plan** (Ctrl+M) for `05`, and watch the Messages tab for
   `STATISTICS IO` in `03`, `04` and `05`.
3. Run `01` to `06` in order, each as a whole script. `05` creates a small procedure,
   `HoldDemo.BigCustomerOrders`, so that every run starts from a newly compiled plan.
4. Run `07` to remove the `HoldDemo` schema.

The logical reads in the comments are from SQL Server 2022 at compatibility level 160; yours can differ a little.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders.sql`](01-setup-orders.sql) | 100,000 orders for 1,000 customers, with an index on CustomerID | 2016 | 1:23 |
| [`02-derived-table.sql`](02-derived-table.sql) | a derived table: a subquery in FROM, used once | 2008 | 1:47 |
| [`03-cte.sql`](03-cte.sql) | a CTE: the same query with a name, and proof that using it twice runs it twice | 2008 | 2:15 |
| [`04-temp-table.sql`](04-temp-table.sql) | a temp table: stored once in tempdb, with statistics | 2016 | 3:16 |
| [`05-table-variable.sql`](05-table-variable.sql) | a table variable: the row estimate with and without deferred compilation | 2016 SP1+ (2019+ for the query hint) | 3:53 |
| [`06-rollback.sql`](06-rollback.sql) | a table variable ignores ROLLBACK; a temp table doesn't | 2016 | 5:55 |
| [`07-cleanup.sql`](07-cleanup.sql) | drop the HoldDemo table and schema, and the temp tables | 2016 | 5:55 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:50 In your head, or on a notepad · 1:23 The demo: 100,000 orders · 1:47 1. Derived table · 2:15 2. CTE: the same query, with a name · 2:43 A CTE used twice runs twice (722 reads) · 3:16 3. Temp table: stored once (361, then 8 reads) · 3:53 4. Table variable on SQL Server 2022: 180 rows estimated · 4:39 The older behaviour: 1 row estimated, 37,525 reads · 5:28 Which one should you use? · 5:55 Advanced: a table variable ignores ROLLBACK · 6:27 Advanced: no statistics, recompiles, versions · 7:14 Common mistakes · 7:43 Recap

## License

MIT. See [LICENSE](LICENSE).
