# sql-server-batch-deletes

Companion scripts for a video on **batching large deletes and updates**: what one big statement locks and logs, and how to do
the same work in small steps.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance. Scripts `02` and `03` read
views that need `VIEW SERVER STATE` (SQL Server 2022: `VIEW SERVER PERFORMANCE STATE`; Azure SQL Database: `VIEW DATABASE STATE`), and
you need a **second query window** to see who waits. On Azure SQL the second window may not have to wait, because of optimized locking.
Everything is created in a schema called `BatchDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open two query windows in **SSMS** or **VS Code with the MSSQL extension**, connected to the same test database.
2. Run `01`. It writes 500,000 rows.
3. Run `02`, and within eight seconds run the `UPDATE` from its comment in the second window. Then do the same with `03`. Both roll back.
4. Run `04` to `07` in order (`06` shows an error on purpose).
5. Run `08` to remove the `BatchDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-logs.sql`](01-setup-logs.sql) | 500,000 log entries, 100,000 of them old | 2016 | 1:18 |
| [`02-everything-at-once.sql`](02-everything-at-once.sql) | two windows: one lock on the whole table, then a rollback | 2016 | 1:41 |
| [`03-one-batch.sql`](03-one-batch.sql) | two windows: 4,000 rows, and nobody waits | 2016 | 2:22 |
| [`04-delete-loop.sql`](04-delete-loop.sql) | the loop, until nothing is left | 2008 | 2:54 |
| [`05-update-along-the-key.sql`](05-update-along-the-key.sql) | an update that is safe to run again | 2008 | 3:31 |
| [`06-foreign-key-and-truncate.sql`](06-foreign-key-and-truncate.sql) | a foreign key: index the child column; TRUNCATE is refused | 2005 | 6:07 |
| [`07-optimized-locking-check.sql`](07-optimized-locking-check.sql) | is optimized locking on? (switching it on needs SQL Server 2025) | 2005 | 6:36 |
| [`08-cleanup.sql`](08-cleanup.sql) | drops the demo tables and schema | 2016 | 7:01 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:50 One staircase · 1:18 The demo: half a million log entries · 1:41 Everything at once · 2:22 One batch of 4,000 · 2:54 The loop · 3:31 An update: walk along the key · 4:01 What makes the loop fast · 4:32 The best delete is no delete · 5:11 Advanced: optimized locking, foreign keys · 6:07 A foreign key: index it, no TRUNCATE · 6:36 Optimized locking on SQL Server 2025 · 7:01 Common mistakes · 7:27 Recap

## License

MIT. See [LICENSE](LICENSE).
