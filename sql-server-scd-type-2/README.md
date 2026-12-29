# sql-server-scd-type-2

Companion scripts for a video on **slowly changing dimensions, type 2**: keeping history when a customer moves, in
one transaction.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance. Everything is created
in a schema called `ScdDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `06` in order.
3. Run `07` to remove the `ScdDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-dimension-and-file.sql`](01-setup-dimension-and-file.sql) | a customer dimension with history columns, and today's file | 2016 | 1:01 |
| [`02-the-load.sql`](02-the-load.sql) | close the changed rows, insert new ones, in one transaction | 2016 | 1:37 |
| [`03-the-dimension.sql`](03-the-dimension.sql) | Ann's old row is closed, her new row is current | 2016 | 2:08 |
| [`04-as-of-a-date.sql`](04-as-of-a-date.sql) | where did each customer live on 1 March? | 2016 | 2:33 |
| [`05-run-again.sql`](05-run-again.sql) | the same load again changes nothing | 2016 | 2:54 |
| [`06-null-safe-compare-except.sql`](06-null-safe-compare-except.sql) | a column that allows NULL: <> misses a change, EXISTS with EXCEPT sees it | 2016 | 4:06 |
| [`07-cleanup.sql`](07-cleanup.sql) | drops the demo tables and schema | 2016 | 4:39 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:42 An address book · 1:01 The demo: a customer dimension · 1:37 The load, in one transaction · 2:08 Ann now has two rows · 2:33 As of a date · 2:54 Load the same file again · 3:07 Nothing changes · 3:25 Advanced: no transaction, NULL values, the index · 4:06 EXISTS with EXCEPT finds NULL changes · 4:39 Common mistakes · 5:07 Recap

## License

MIT. See [LICENSE](LICENSE).
