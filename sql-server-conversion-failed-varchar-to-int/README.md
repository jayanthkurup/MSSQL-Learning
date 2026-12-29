# sql-server-conversion-failed-varchar-to-int

Companion scripts for a video on **"Conversion failed when converting varchar to int"**: finding the rows that
won't convert, and why ISNUMERIC is the wrong test.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2012 or later** for `TRY_CONVERT`, or Azure SQL Database or Managed Instance. Scripts `01` and `07`
use `DROP ... IF EXISTS` (SQL Server 2016 or later). Everything is created in a schema called `TryDemo`, and the scripts
only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `06` in order (`02` fails on purpose).
3. Run `07` to remove the `TryDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-staging-quantities.sql`](01-setup-staging-quantities.sql) | a staging table with quantities stored as text | 2016 | 0:57 |
| [`02-cast-fails.sql`](02-cast-fails.sql) | CAST stops at the first value it cannot convert | 2005 | 1:21 |
| [`03-isnumeric-trap.sql`](03-isnumeric-trap.sql) | ISNUMERIC says yes to values int will not take | 2012 | 1:42 |
| [`04-find-bad-rows.sql`](04-find-bad-rows.sql) | find the rows with a value that will not convert | 2012 | 2:16 |
| [`05-load-good-rows.sql`](05-load-good-rows.sql) | load the rows that convert, with TRY_CONVERT | 2012 | 2:39 |
| [`06-decimal-then-int.sql`](06-decimal-then-int.sql) | 3.5 as 3: convert to decimal first, then to int | 2012 | 3:34 |
| [`07-cleanup.sql`](07-cleanup.sql) | drops the demo tables and schema | 2016 | 3:54 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:40 A cash machine for whole notes · 0:57 The demo: quantities as text · 1:21 CAST fails: Msg 245 · 1:42 The ISNUMERIC trap · 2:16 Find the bad rows · 2:39 Load the good rows · 2:57 Advanced: CASE guards, TRY_PARSE, decimals · 3:34 Decimal first, then int · 3:54 Common mistakes · 4:19 Recap

## License

MIT. See [LICENSE](LICENSE).
