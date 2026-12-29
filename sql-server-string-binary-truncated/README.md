# sql-server-string-binary-truncated

Companion scripts for a video on **"String or binary data would be truncated"**: finding exactly which column and
value is too long.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2019 or later at compatibility level 150** for the detailed message in script `02`, or Azure SQL Database
or Managed Instance. The other scripts run on SQL Server 2016 or later (`DROP ... IF EXISTS`). Everything is created in a
schema called `TruncDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `07` in order (`02` fails on purpose).
3. Run `08` to remove the `TruncDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-customer-and-staging.sql`](01-setup-customer-and-staging.sql) | a customer table, and a staging table with wider columns | 2016 | 1:01 |
| [`02-the-load-fails.sql`](02-the-load-fails.sql) | the load fails, and names one table, column and value | 2019 | 1:28 |
| [`03-find-too-long.sql`](03-find-too-long.sql) | find every row and column that is too long | 2016 | 2:02 |
| [`04-load-what-fits.sql`](04-load-what-fits.sql) | load the rows that fit | 2016 | 2:37 |
| [`05-silent-cuts.sql`](05-silent-cuts.sql) | variables and CAST cut the value with no error | 2016 | 2:50 |
| [`06-datalength-and-nvarchar-size.sql`](06-datalength-and-nvarchar-size.sql) | DATALENGTH counts every byte; COL_LENGTH on nvarchar returns bytes | 2016 | 3:48 |
| [`07-ansi-warnings-off.sql`](07-ansi-warnings-off.sql) | with ANSI_WARNINGS OFF, an insert cuts the value silently | 2016 | 4:12 |
| [`08-cleanup.sql`](08-cleanup.sql) | drops the demo tables and schema | 2016 | 4:33 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:43 Parcels and a letterbox · 1:01 The demo: ten characters allowed · 1:28 The message: Msg 2628 · 2:02 Find every value that is too long · 2:37 Load the rows that fit · 2:50 The silent version · 3:11 Advanced: spaces, nvarchar, ANSI_WARNINGS · 3:48 DATALENGTH and nvarchar sizes · 4:12 ANSI_WARNINGS OFF cuts silently · 4:33 Common mistakes · 4:57 Recap

## License

MIT. See [LICENSE](LICENSE).
