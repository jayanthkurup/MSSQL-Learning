# sql-server-identity-vs-sequence

Companion scripts for a video on **IDENTITY and SEQUENCE**: why automatic numbers have gaps, how to read the
new number safely, and which one to choose.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later**, or Azure SQL Database or Managed Instance; `08` (the IDENTITY cache) needs SQL Server
2017 or later. Everything is created in a schema called `NumberDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `10` in order, in one window. Run `01` again if you want to start over.
3. `08` switches the database's IDENTITY cache off and, in its last line, back on: run it whole.
4. Run `11` to remove the `NumberDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders-log-trigger.sql`](01-setup-orders-log-trigger.sql) | orders, a log, and a small trigger | 2016 | 1:25 |
| [`02-scope-identity.sql`](02-scope-identity.sql) | which function reads the right number | 2005 | 1:54 |
| [`03-rollback-gap.sql`](03-rollback-gap.sql) | a rollback uses up a number | 2005 | 2:31 |
| [`04-identity-insert-and-reseed.sql`](04-identity-insert-and-reseed.sql) | a number by hand, then move the counter | 2005 | 3:07 |
| [`05-sequence-two-tables.sql`](05-sequence-two-tables.sql) | one counter for two tables | 2012 | 3:48 |
| [`06-number-before-insert.sql`](06-number-before-insert.sql) | NEXT VALUE FOR into a variable | 2012 | 4:09 |
| [`07-no-gaps-counter.sql`](07-no-gaps-counter.sql) | your own counter: no gaps, and callers wait | 2005 | 5:05 |
| [`08-identity-cache.sql`](08-identity-cache.sql) | switch off the IDENTITY cache, then set it back | 2017 | 5:44 |
| [`09-sequence-cache.sql`](09-sequence-cache.sql) | choose the cache of a sequence, or NO CACHE | 2012 | 6:42 |
| [`10-int-range.sql`](10-int-range.sql) | how much of the int range each table has used | 2005 | 7:13 |
| [`11-cleanup.sql`](11-cleanup.sql) | drop the NumberDemo objects and schema | 2016 | 7:13 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:55 The ticket machine in a bakery · 1:25 The demo: orders, a log and a trigger · 1:54 Which number did my row get? · 2:31 A rollback leaves a gap · 3:07 Put a number in by hand, move the counter · 3:48 SEQUENCE: one counter for two tables · 4:09 The number before the insert · 4:28 Which one should you use? · 5:05 No gaps allowed: your own counter · 5:44 Advanced: switch off the IDENTITY cache · 6:42 Advanced: the cache of a sequence · 7:13 Advanced: how much of the int range is used · 7:42 Common mistakes · 8:11 Recap

## License

MIT. See [LICENSE](LICENSE).
