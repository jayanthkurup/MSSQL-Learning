# sql-server-new-tsql-2022-2025

Companion scripts for a video on **new T-SQL**: four features from SQL Server 2022 that make everyday queries shorter. The video
also describes what SQL Server 2025 adds; those features are not part of the scripts.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2022 or later**, or Azure SQL Database or Managed Instance, with database **compatibility level 160 or higher**
(`GENERATE_SERIES` and the `WINDOW` clause need it). Everything is created in a schema called `NewDemo`, and the scripts only ever drop
their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`, and then `02` to `05` in any order.
3. `06` raises the level of the current database to 160 if it is lower: run it only on a test database.
4. Run `07` to remove the `NewDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-products-and-sales.sql`](01-setup-products-and-sales.sql) | four products with missing prices, and four days with sales | 2016 | 1:26 |
| [`02-greatest-least.sql`](02-greatest-least.sql) | the cheapest and the dearest price in one row | 2022 | 1:47 |
| [`03-generate-series.sql`](03-generate-series.sql) | every day of the week, also the days without sales | 2022 | 2:19 |
| [`04-is-distinct-from.sql`](04-is-distinct-from.sql) | a comparison that understands NULL | 2022 | 2:55 |
| [`05-window-clause.sql`](05-window-clause.sql) | one window, three functions | 2022 | 3:37 |
| [`06-compatibility-level.sql`](06-compatibility-level.sql) | after an upgrade: read the level, then raise it (changes the current database) | 2022 | 6:09 |
| [`07-cleanup.sql`](07-cleanup.sql) | drops the demo tables and schema | 2016 | 6:43 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:54 The bottle opener · 1:26 The demo: four products, four days · 1:47 GREATEST and LEAST · 2:19 GENERATE_SERIES · 2:55 IS DISTINCT FROM · 3:37 The WINDOW clause · 4:08 Three more that you have seen · 4:32 What SQL Server 2025 adds · 5:19 Advanced: compatibility levels · 6:09 Check and raise the compatibility level · 6:43 Common mistakes · 7:14 Recap

## License

MIT. See [LICENSE](LICENSE).
