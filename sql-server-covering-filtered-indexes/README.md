# sql-server-covering-filtered-indexes

Companion scripts for a video on **covering and filtered indexes**: how to remove a key lookup with `INCLUDE`, and how to index only
the rows that you search for.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance. Everything is created in a schema
called `CoverDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`. It also switches on `STATISTICS IO`, so keep using the **same window**.
3. Run `02` to `09` in order, and compare the logical reads in the Messages tab. Scripts `08` and `09` show an error on purpose.
4. Run `10` to remove the `CoverDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders.sql`](01-setup-orders.sql) | 200,000 orders and one index; also switches on STATISTICS IO | 2016 | 1:22 |
| [`02-key-lookup.sql`](02-key-lookup.sql) | an index that knows only the customer | 2016 | 1:51 |
| [`03-covering-index.sql`](03-covering-index.sql) | the same index with INCLUDE | 2016 | 2:24 |
| [`04-one-more-column.sql`](04-one-more-column.sql) | a column that is not in the index | 2016 | 2:54 |
| [`05-filtered-index.sql`](05-filtered-index.sql) | an index that holds only the open orders | 2016 | 3:24 |
| [`06-index-size.sql`](06-index-size.sql) | entries and pages of each index | 2016 | 4:05 |
| [`07-variable-trap.sql`](07-variable-trap.sql) | a variable hides the value from the plan; needs script 05 | 2016 | 4:26 |
| [`08-unique-filtered.sql`](08-unique-filtered.sql) | many NULL values, but no address twice | 2016 | 5:07 |
| [`09-quoted-identifier-off.sql`](09-quoted-identifier-off.sql) | QUOTED_IDENTIFIER off: a change to the filtered index fails, and a list of the old modules; needs script 08 | 2008 | 6:00 |
| [`10-cleanup.sql`](10-cleanup.sql) | drops the demo tables and schema | 2016 | 6:25 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:48 The index of a cookbook · 1:22 The demo: 1,000 open orders · 1:51 The key lookup · 2:24 INCLUDE: a covering index · 2:54 One more column · 3:24 A filtered index · 4:05 How big are the indexes? · 4:26 The trap: a variable · 5:07 Advanced: unique, settings, simple filters · 6:00 QUOTED_IDENTIFIER off: the update fails · 6:25 Common mistakes · 6:59 Recap

## License

MIT. See [LICENSE](LICENSE).
