# sql-server-json-openjson-json-value-for-json

Companion scripts for a video on **JSON in T-SQL**: reading values with `JSON_VALUE` and `JSON_QUERY`,
turning a list into rows with `OPENJSON`, and returning rows as JSON with `FOR JSON PATH`.

Watch the video: https://youtu.be/qXDHUvnTEKc

## Requirements

**SQL Server 2016 or later** with database compatibility level 130 or higher, or Azure SQL Database or
Managed Instance. Everything is created in a schema called `JsonDemo`, and the scripts only ever drop
their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
   In `sqlcmd`, add `-I`: the index in `09` needs `QUOTED_IDENTIFIER ON`, which SSMS and VS Code set for you.
2. Run `01` to `09` in order. `04` **fails on purpose**.
3. Run `10` to remove the `JsonDemo` schema.

Long `FOR JSON` results (script `07`) reach the client split over several rows. An application must read
and join all of them, or assign the result to an `nvarchar(max)` variable first.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-message.sql`](01-setup-message.sql) | one JSON message in a table, with an ISJSON check | 2016 | 1:36 |
| [`02-json-value-json-query.sql`](02-json-value-json-query.sql) | read single values, and a whole object | 2016 | 2:12 |
| [`03-wrong-path-gives-null.sql`](03-wrong-path-gives-null.sql) | a wrong path gives NULL, with no error | 2016 | 2:44 |
| [`04-strict-mode.sql`](04-strict-mode.sql) | the same wrong path, with an error | 2016 | 3:23 |
| [`05-openjson-rows.sql`](05-openjson-rows.sql) | a JSON list becomes rows with real types | 2016 | 3:45 |
| [`06-load-into-a-table.sql`](06-load-into-a-table.sql) | insert the rows into a normal table | 2016 | 4:14 |
| [`07-for-json-path.sql`](07-for-json-path.sql) | rows back to JSON, with nested objects | 2016 | 4:47 |
| [`08-for-json-null-values.sql`](08-for-json-null-values.sql) | NULL values are left out, unless you ask | 2016 | 5:14 |
| [`09-index-a-json-value.sql`](09-index-a-json-value.sql) | a computed column and an index on one value | 2016 | 6:09 |
| [`10-cleanup.sql`](10-cleanup.sql) | drop the JsonDemo tables and schema | 2016 | 6:09 |

Video chapters: 0:00 Intro · 0:10 Overview · 1:01 Three ways to read JSON, one way to write it · 1:36 The demo: one message, stored as it arrived · 2:12 Reading single values · 2:44 A wrong path gives NULL, with no error · 3:23 Strict mode: ask for an error · 3:45 OPENJSON: a list becomes rows · 4:14 Load the rows into a normal table · 4:47 FOR JSON PATH: rows back to JSON · 5:14 FOR JSON leaves out NULL values · 5:41 Keep JSON, or use columns? · 6:09 Advanced: an index on one JSON value · 6:47 Common mistakes · 7:14 Recap

## License

MIT. See [LICENSE](LICENSE).
