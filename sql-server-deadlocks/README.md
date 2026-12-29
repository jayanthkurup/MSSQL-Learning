# sql-server-deadlocks

Companion scripts for a video on **deadlocks**: make one on purpose, read the report that SQL Server keeps, and fix the two
most common causes.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Managed Instance. On **Azure SQL Database** everything
works except script `03`, which reads the `system_health` session. Script `03` needs the `VIEW SERVER STATE` permission (on SQL Server
2022, `VIEW SERVER PERFORMANCE STATE` is enough). You need **two query windows** on a test database. Everything is in a schema called
`DeadDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open two query windows, A and B, in **SSMS** or **VS Code with the MSSQL extension**, connected to the same test database.
2. Run `01` in window A.
3. In `02`, `04`, `05` and `06`, the comments say which lines belong to which window. Start window A first, and window B within a few
   seconds. `02` and `05` **fail on purpose** in one of the two windows.
4. Run `03` right after `02` to see that deadlock.
5. Run `07` in one window: it succeeds the first time, unless something else is holding the rows.
6. Run `08` in one window.
7. Run `09` to remove the `DeadDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-accounts-and-stock.sql`](01-setup-accounts-and-stock.sql) | two accounts and one product | 2016 | 1:23 |
| [`02-deadlock-different-order.sql`](02-deadlock-different-order.sql) | two windows: one of them fails on purpose with error 1205 | 2008 | 1:39 |
| [`03-read-the-graph.sql`](03-read-the-graph.sql) | the last deadlock, from the system_health session | 2012 | 2:07 |
| [`04-fix-same-order.sql`](04-fix-same-order.sql) | two windows: window B waits, and nobody fails | 2008 | 3:07 |
| [`05-deadlock-read-then-write.sql`](05-deadlock-read-then-write.sql) | two windows: one of them fails on purpose with error 1205 | 2008 | 3:39 |
| [`06-fix-updlock.sql`](06-fix-updlock.sql) | two windows: window B waits when it reads | 2008 | 4:10 |
| [`07-retry.sql`](07-retry.sql) | a loop that tries three times | 2012 | 4:35 |
| [`08-deadlock-priority-low.sql`](08-deadlock-priority-low.sql) | a nightly job offers itself as the deadlock victim | 2005 | 5:45 |
| [`09-cleanup.sql`](09-cleanup.sql) | drops the demo tables and schema | 2016 | 6:15 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:51 One knife, one fork · 1:23 The demo: two accounts, one product · 1:39 Cause 1: a different order · 2:07 Find the deadlock report · 2:39 Read the graph: three questions · 3:07 Fix 1: the same order everywhere · 3:39 Cause 2: both read, then both write · 4:10 Fix 2: UPDLOCK · 4:35 The safety net: try again · 5:06 Advanced: indexes, priority, row versions · 5:45 DEADLOCK_PRIORITY: the job loses · 6:15 Common mistakes · 6:43 Recap

## License

MIT. See [LICENSE](LICENSE).
