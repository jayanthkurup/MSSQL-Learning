# sql-server-parameter-sniffing-recompile-optimize-for

Companion scripts for a video on **parameter sniffing in SQL Server**: a procedure over
skewed data (one customer with 99,000 orders, a thousand with one), the cached plan built for
whichever value comes first, and the fixes: `OPTION (RECOMPILE)`, `OPTIMIZE FOR` a value and
`OPTIMIZE FOR UNKNOWN`, with a pointer to SQL Server 2022's Query Store hints and Parameter
Sensitive Plan optimization.

Watch the video: https://youtu.be/ysk8bKvbtrw

## Requirements

**SQL Server 2016 SP1 or later** (`CREATE OR ALTER`), or Azure SQL Database or Managed Instance.
Everything is created in a schema called `SniffDemo`, and the scripts only ever drop its own
objects. Nothing clears the server's plan cache: `04` uses `sp_recompile` on this one procedure.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Turn on **Include Actual Execution Plan** (Ctrl+M) and watch the Messages tab for
   `STATISTICS IO`.
3. Run `01` to `08` in order. The comments say which plan to expect; exact numbers can differ.
4. Run `09` to remove the `SniffDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-skewed-orders.sql`](01-setup-skewed-orders.sql) | 100,000 orders: customer 1 has 99,000, customers 2-1001 one each | 2016 | 1:28 |
| [`02-procedure.sql`](02-procedure.sql) | the procedure: one parameter, one SELECT | 2016 SP1 | 1:59 |
| [`03-small-customer-first.sql`](03-small-customer-first.sql) | the plan built for 1 row, reused for 99,000 (watch STATISTICS IO) | 2008 | 2:26 |
| [`04-big-customer-first.sql`](04-big-customer-first.sql) | sp_recompile this procedure only, then the scan reused for 1 row | 2008 | 3:23 |
| [`05-option-recompile.sql`](05-option-recompile.sql) | fix 1: OPTION (RECOMPILE) | 2016 SP1 | 4:22 |
| [`06-optimize-for-value.sql`](06-optimize-for-value.sql) | fix 2: OPTIMIZE FOR (@CustomerID = 1) | 2016 SP1 | 5:04 |
| [`07-optimize-for-unknown.sql`](07-optimize-for-unknown.sql) | fix 3: OPTIMIZE FOR UNKNOWN (the average, 99.9 rows) | 2016 SP1 | 5:33 |
| [`08-plan-reuse.sql`](08-plan-reuse.sql) | sys.dm_exec_procedure_stats: one cached plan, two executions | 2008 | 6:08 |
| [`09-cleanup.sql`](09-cleanup.sql) | drop the SniffDemo procedures, table and schema | 2016 | 6:08 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:50 What parameter sniffing is · 1:28 The demo: 100,000 skewed orders · 1:59 One procedure, two right plans · 2:26 Small customer first: 4 vs 198,174 reads · 2:53 The same plan for both calls · 3:23 Big customer first: 361 reads for one row · 3:52 Now the small customer pays · 4:22 Fix 1: OPTION (RECOMPILE) · 5:04 Fix 2: OPTIMIZE FOR a value · 5:33 Fix 3: OPTIMIZE FOR UNKNOWN · 6:08 See the plan reuse · 6:27 Advanced: Query Store hints, PSP, versions · 7:23 Common mistakes · 7:50 Recap

## License

MIT. See [LICENSE](LICENSE).
