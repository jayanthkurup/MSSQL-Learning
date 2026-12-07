# sql-server-views-inline-tvf-scalar-udf-inlining

Companion scripts for a video on **views, inline table-valued functions and scalar
functions in SQL Server**: three ways to reuse query logic, why a scalar function in `WHERE` or
`SELECT` can be slow (once per row, and a serial plan), SQL Server 2019's scalar UDF inlining and
when it doesn't apply, and an inline TVF with `CROSS APPLY` as the fix that works on every version.

Watch the video: https://www.youtube.com/playlist?list=PLFLWKn74Ke8dMer9p8g7Ij95Y_0u3to6M (series playlist; the direct link is added once the video is public)

## Requirements

**SQL Server 2016 SP1 or later** (for `CREATE OR ALTER` and `DROP ... IF EXISTS`), or Azure SQL
Database or Managed Instance. `06` and `07` need **SQL Server 2019 or later**: the
`is_inlineable` column doesn't exist before that, and inlining needs the database at
compatibility level 150 or higher. Everything is created in a schema called `Shop`, and the
scripts only ever drop `Shop`'s own objects, so use a test database.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`, then `02` to `08` in order. Each script's comments show the expected result.
3. Run `09` to remove the `Shop` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-shop-orderlines.sql`](01-setup-shop-orderlines.sql) | the Shop schema and six order lines (drops only Shop's own objects) | 2016 | 1:28 |
| [`02-view.sql`](02-view.sql) | CREATE OR ALTER VIEW, then query it like a table | 2016 SP1 | 1:53 |
| [`03-inline-tvf.sql`](03-inline-tvf.sql) | an inline table-valued function: a view with parameters | 2016 SP1 | 2:22 |
| [`04-scalar-udf.sql`](04-scalar-udf.sql) | a scalar function in SELECT | 2016 SP1 | 2:52 |
| [`05-scalar-udf-in-where.sql`](05-scalar-udf-in-where.sql) | the same function in WHERE: called once for every row | 2016 SP1 | 3:22 |
| [`06-is-inlineable.sql`](06-is-inlineable.sql) | sys.sql_modules.is_inlineable: can SQL Server 2019 inline the function? | 2019 | 3:57 |
| [`07-not-inlineable.sql`](07-not-inlineable.sql) | GETDATE() inside a function blocks inlining (is_inlineable = 0) | 2019 | 4:30 |
| [`08-inline-tvf-fix.sql`](08-inline-tvf-fix.sql) | the fix on every version: an inline TVF called with CROSS APPLY | 2016 SP1 | 4:56 |
| [`09-cleanup.sql`](09-cleanup.sql) | drop the Shop schema's objects and the schema | 2016 | 4:56 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:54 Three kinds of recipe card · 1:28 The demo: six order lines · 1:53 A view: a saved SELECT · 2:22 An inline TVF: a view with parameters · 2:52 A scalar function in SELECT · 3:22 The same function in WHERE · 3:57 SQL Server 2019: scalar UDF inlining · 4:30 When inlining doesn't apply · 4:56 The fix on every version: an inline TVF · 5:38 Advanced: multi-statement TVFs and versions · 6:21 Common mistakes · 6:51 Recap

## License

MIT. See [LICENSE](LICENSE).
