# sql-server-paging-offset-fetch-vs-keyset

Companion scripts for a video on **paging in SQL Server**: why `OFFSET ... FETCH` gets slower on every
page, and how keyset paging keeps every page at the same cost.

Watch the video: https://youtu.be/2_IB-ARjADc

## Requirements

**SQL Server 2016 or later**, or Azure SQL Database or Managed Instance. Everything is created in a schema
called `PageDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `06` in order, and read the logical reads on the Messages tab for `02` to `04`.
3. Run `07` to remove the `PageDemo` schema.

Run `05` once only. To run it again, start from `01`, because it adds an order.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders-and-index.sql`](01-setup-orders-and-index.sql) | 100,000 orders, and an index that matches the sort | 2016 | 1:24 |
| [`02-offset-first-page.sql`](02-offset-first-page.sql) | OFFSET FETCH, page 1 | 2012 | 1:56 |
| [`03-offset-page-5000.sql`](03-offset-page-5000.sql) | the same query, page 5,000 | 2012 | 2:26 |
| [`04-keyset-page-5000.sql`](04-keyset-page-5000.sql) | keyset paging, the same ten rows | 2008 | 3:01 |
| [`05-new-row-between-pages.sql`](05-new-row-between-pages.sql) | a new order makes one row appear twice | 2012 | 3:33 |
| [`06-keyset-no-repeats.sql`](06-keyset-no-repeats.sql) | keyset paging at the same moment | 2008 | 3:59 |
| [`07-cleanup.sql`](07-cleanup.sql) | drop the PageDemo table and schema | 2016 | 3:59 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:54 Counting pages, or using a bookmark · 1:24 The demo: 100,000 orders and one index · 1:56 OFFSET FETCH: the first page · 2:26 OFFSET FETCH: page 5,000 · 3:01 Keyset: continue after the last row · 3:33 A new order arrives between two pages · 3:59 The same moment, with keyset · 4:15 Which one should you use? · 4:42 Advanced: page numbers, direction and totals · 5:31 Common mistakes · 6:01 Recap

## License

MIT. See [LICENSE](LICENSE).
