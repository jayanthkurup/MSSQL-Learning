# sql-server-set-operators-union-intersect-except

Companion scripts for a video on **the set operators in SQL Server**: `UNION ALL`, `UNION`,
`INTERSECT` and `EXCEPT`, run on two versions of a small price list. They show what `UNION` costs
on top of `UNION ALL`, that set operators treat two NULLs as the same value where a join does not,
and a query that lists every difference between two tables.

Watch the video: https://youtu.be/mYKu2FLavb8

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance.
The queries in `02` to `08` work on SQL Server 2008 and later. Everything is created in a schema
called `SetDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `08` in order, and compare each result with the comment at the end of the script.
   For `04`, turn on **Include Actual Execution Plan** (Ctrl+M) to see the extra sort.
3. Run `09` to remove the `SetDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-price-lists.sql`](01-setup-price-lists.sql) | two price lists, last year's and this year's, five products each | 2016 | 1:30 |
| [`02-union-all.sql`](02-union-all.sql) | UNION ALL: stack two results and keep every row | 2008 | 2:01 |
| [`03-union.sql`](03-union.sql) | UNION: stack them and remove the duplicate rows | 2008 | 2:21 |
| [`04-union-hidden-work.sql`](04-union-hidden-work.sql) | UNION ALL and UNION on one column: compare the two plans | 2008 | 2:45 |
| [`05-intersect.sql`](05-intersect.sql) | INTERSECT: the rows in both, with NULLs treated as the same value | 2008 | 3:35 |
| [`06-join-loses-null-row.sql`](06-join-loses-null-row.sql) | the same question as a join loses the row with a NULL | 2008 | 3:55 |
| [`07-except.sql`](07-except.sql) | EXCEPT in both directions: the order matters | 2008 | 4:21 |
| [`08-compare-two-tables.sql`](08-compare-two-tables.sql) | every difference between two tables, labelled | 2008 | 4:45 |
| [`09-cleanup.sql`](09-cleanup.sql) | drop the SetDemo tables and schema | 2016 | 4:45 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:51 Two guest lists on paper · 1:30 The demo: two price lists · 2:01 UNION ALL: keep every row · 2:21 UNION: remove the duplicate rows · 2:45 UNION's hidden work: the sort · 3:35 INTERSECT: the rows in both, NULLs included · 3:55 The same question as a join loses a row · 4:21 EXCEPT: the order matters · 4:45 Compare two tables: every difference · 5:16 Advanced: precedence, duplicates, plans · 6:07 Common mistakes · 6:34 Recap

## License

MIT. See [LICENSE](LICENSE).
