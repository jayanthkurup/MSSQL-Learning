# sql-server-computed-columns

Companion scripts for a video on **computed columns**: how to give an expression a name, put an index on it, and make a query fast
without changing the query.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`; script `08` needs 2016 SP1 for `CREATE OR ALTER`), or Azure SQL Database or Managed Instance. Everything is created in a schema
called `ComputedDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`. It also switches on `STATISTICS IO`, so keep using the **same window**.
3. Run `02` to `08` in order, and compare the logical reads in the Messages tab. Scripts `06` and `08` show an error on purpose.
4. Run `09` to remove the `ComputedDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders.sql`](01-setup-orders.sql) | 200,000 orders with an email address; also switches on STATISTICS IO | 2016 | 1:24 |
| [`02-slow-search.sql`](02-slow-search.sql) | a search that an index on Email cannot seek | 2016 | 1:46 |
| [`03-computed-column.sql`](03-computed-column.sql) | the expression gets a name | 2016 | 2:21 |
| [`04-index-the-column.sql`](04-index-the-column.sql) | an index on it, and the old query again; needs script 03 | 2016 | 2:52 |
| [`05-same-formula.sql`](05-same-formula.sql) | Quantity * Price against Price * Quantity | 2016 | 3:32 |
| [`06-not-deterministic.sql`](06-not-deterministic.sql) | a formula with today's date cannot have an index | 2016 | 4:07 |
| [`07-column-properties.sql`](07-column-properties.sql) | formula, deterministic, indexable; needs scripts 03, 05 and 06 | 2016 | 4:48 |
| [`08-old-procedure-quoted-identifier.sql`](08-old-procedure-quoted-identifier.sql) | a procedure created with QUOTED_IDENTIFIER off keeps it, its update fails, and the fix; needs script 04 | 2016 SP1 | 6:11 |
| [`09-cleanup.sql`](09-cleanup.sql) | drops the demo procedure, table and schema | 2016 | 6:41 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:51 The letters in a post office · 1:24 The demo: 200,000 orders · 1:46 A search that an index cannot seek · 2:21 Step 1: a computed column · 2:52 Step 2: an index on it · 3:32 The trap: the same formula · 4:07 Not every formula can have an index · 4:48 What kind of column is it? · 5:20 Advanced: float, statistics, settings · 6:11 An old procedure with QUOTED_IDENTIFIER off · 6:41 Common mistakes · 7:14 Recap

## License

MIT. See [LICENSE](LICENSE).
