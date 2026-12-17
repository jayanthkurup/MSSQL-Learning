# sql-server-cross-apply-outer-apply-top-n-values

Companion scripts for a video on **CROSS APPLY and OUTER APPLY in SQL Server**: the operator that
runs a query once for every row. Three jobs are shown on small tables: the top 2 orders for every
customer, a calculation that is named once and reused in SELECT, WHERE and ORDER BY, and turning
quarter columns into rows with a `VALUES` list.

Watch the video: https://youtu.be/ZSGxGVucpU0

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance.
APPLY itself is SQL Server 2005 and later, and the `VALUES` lists used in `04` and `05` are 2008
and later. Everything is created in a schema called `ApplyDemo`, and the scripts only ever drop
their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `05` in order, and compare each result with the comment at the end of the script.
3. Run `06` to remove the `ApplyDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-tables.sql`](01-setup-tables.sql) | four customers, seven orders, and a sales table with one column per quarter | 2016 | 1:28 |
| [`02-cross-apply-top-n.sql`](02-cross-apply-top-n.sql) | CROSS APPLY: the top 2 orders for every customer | 2008 | 1:55 |
| [`03-outer-apply.sql`](03-outer-apply.sql) | OUTER APPLY: the same, keeping the customer with no orders | 2008 | 2:23 |
| [`04-reuse-a-calculation.sql`](04-reuse-a-calculation.sql) | CROSS APPLY (VALUES ...): name a calculation once and reuse it | 2008 | 2:47 |
| [`05-unpivot-with-values.sql`](05-unpivot-with-values.sql) | CROSS APPLY (VALUES ...): columns into rows, keeping the NULL | 2008 | 3:32 |
| [`06-cleanup.sql`](06-cleanup.sql) | drop the ApplyDemo tables and schema | 2016 | 3:32 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:50 For each row on the left, run the query on the right · 1:28 The demo: four customers, seven orders · 1:55 CROSS APPLY: the top 2 orders for every customer · 2:23 OUTER APPLY: keep the rows with no result · 2:47 Name a calculation once, with VALUES · 3:32 Columns into rows, with VALUES · 4:01 When should you use which? · 4:28 Advanced: what the plans show · 5:12 Advanced: ROW_NUMBER, table-valued functions, versions · 5:47 Common mistakes · 6:14 Recap

## License

MIT. See [LICENSE](LICENSE).
