# sql-server-string-agg-string-split-concat-ws

Companion scripts for a video on **string functions in SQL Server**: building a list from rows with
`STRING_AGG`, splitting a list into rows with `STRING_SPLIT`, joining columns with `CONCAT_WS`, and
cleaning both ends with `TRIM`.

Watch the video: https://youtu.be/0oevuzfj8ds

## Requirements

**SQL Server 2017 or later**, or Azure SQL Database or Managed Instance. Script `06` needs
**SQL Server 2022** or Azure SQL. `STRING_SPLIT` needs database compatibility level 130 or higher.
Everything is created in a schema called `StringDemo`, and the
scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `09` in order. The first query in `04` **fails on purpose**.
3. Run `10` to remove the `StringDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-customers.sql`](01-setup-customers.sql) | three customers and their purchases | 2016 | 1:35 |
| [`02-string-agg.sql`](02-string-agg.sql) | many rows become one list, in the order you set | 2017 | 2:08 |
| [`03-string-agg-null-values.sql`](03-string-agg-null-values.sql) | STRING_AGG skips NULL values, and how to show them | 2017 | 2:42 |
| [`04-8000-byte-limit.sql`](04-8000-byte-limit.sql) | a long list fails with Msg 9829, and the max type fixes it | 2017 | 3:17 |
| [`05-string-split.sql`](05-string-split.sql) | one list becomes many rows, and a list as a parameter | 2016 | 3:50 |
| [`06-string-split-ordinal.sql`](06-string-split-ordinal.sql) | the position of each item | 2022 | 4:22 |
| [`07-concat-ws.sql`](07-concat-ws.sql) | the plus sign, CONCAT and CONCAT_WS on missing values | 2017 | 4:52 |
| [`08-trim.sql`](08-trim.sql) | remove spaces, or the characters you name | 2017 | 5:24 |
| [`09-clean-a-messy-list.sql`](09-clean-a-messy-list.sql) | split, trim, remove repeats, and build the list again | 2017 | 5:50 |
| [`10-cleanup.sql`](10-cleanup.sql) | drop the StringDemo tables and schema | 2016 | 5:50 |

Video chapters: 0:00 Intro · 0:10 Overview · 1:00 Two directions, two helpers · 1:35 The demo: three customers and their purchases · 2:08 STRING_AGG: many rows, one list · 2:42 STRING_AGG skips NULL values · 3:17 The 8,000-byte limit, and the fix · 3:50 STRING_SPLIT: one list, many rows · 4:22 Keep the position: the ordinal column · 4:52 Join columns: plus, CONCAT, CONCAT_WS · 5:24 TRIM: spaces, or the characters you name · 5:50 All together: clean a messy list · 6:14 Which function do you need? · 6:43 Advanced: types, estimates, repeated items · 7:31 Common mistakes · 7:58 Recap

## License

MIT. See [LICENSE](LICENSE).
