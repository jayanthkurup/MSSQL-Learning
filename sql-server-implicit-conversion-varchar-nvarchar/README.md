# sql-server-implicit-conversion-varchar-nvarchar

Companion scripts for a video on **implicit conversion in SQL Server**: how an `nvarchar` value
against a `varchar` column turns an index seek into an index scan on a SQL collation, why a Windows
collation can still seek, and how to fix and find the mismatch.

Watch the video: https://youtu.be/rAcXM-j9yME

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance.
Everything is created in a schema called `ConvDemo` (one table, 100,000 small rows), and the scripts
only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Turn on the **actual execution plan**, and run `01` to `08` in order **in the same window**: `01`
   turns on `STATISTICS IO`, so the Messages tab shows the logical reads.
   The second query in `06` **fails on purpose** with a conversion error.
3. Run `09` to remove the `ConvDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-customers.sql`](01-setup-customers.sql) | 100,000 customers; three text columns, two collations, three indexes | 2016 | 1:37 |
| [`02-types-match-seek.sql`](02-types-match-seek.sql) | varchar column, varchar variable: an index seek | 2008 | 2:10 |
| [`03-nvarchar-variable-scan.sql`](03-nvarchar-variable-scan.sql) | an nvarchar variable on a SQL collation: an index scan | 2008 | 2:32 |
| [`04-windows-collation-seek.sql`](04-windows-collation-seek.sql) | the same mismatch on a Windows collation: still a seek | 2008 | 3:18 |
| [`05-convert-the-value.sql`](05-convert-the-value.sql) | the fix when you can't change the caller | 2008 | 3:53 |
| [`06-number-vs-text.sql`](06-number-vs-text.sql) | a number against a text column: a scan, then an error | 2008 | 4:24 |
| [`07-quiet-surprises.sql`](07-quiet-surprises.sql) | varchar with no length, and whole-number division | 2008 | 5:04 |
| [`08-compare-types.sql`](08-compare-types.sql) | list each column's type, length and collation | 2008 | 5:37 |
| [`09-cleanup.sql`](09-cleanup.sql) | drop the ConvDemo table and schema | 2016 | 5:37 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:55 Which side gets converted? · 1:37 The demo: 100,000 customers · 2:10 The types match: an index seek · 2:32 nvarchar variable: an index scan · 3:18 The same mismatch, a Windows collation: a seek · 3:53 The fix: convert the value, not the column · 4:24 A number against a text column · 5:04 Quiet surprises: no error, no warning · 5:37 Find it: compare the types, read the plan · 6:02 Which type should you choose? · 6:31 Advanced: reverse direction, joins, collations · 7:14 Common mistakes · 7:41 Recap

## License

MIT. See [LICENSE](LICENSE).
