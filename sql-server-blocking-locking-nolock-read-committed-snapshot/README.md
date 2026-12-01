# sql-server-blocking-locking-nolock-read-committed-snapshot

Companion scripts for a video on **transactions and locking in SQL Server**:
"why is my query stuck?", told through a library book that's checked out. One window opens a
transaction and doesn't finish; a second window's SELECT waits; you find the blocker with
`sys.dm_exec_requests`, fix it, see why `NOLOCK` isn't a free speed-up, and turn on
`READ_COMMITTED_SNAPSHOT` so readers stop waiting.

Watch the video: https://youtu.be/FWFQZLWShOw

## Requirements

`sys.dm_exec_requests` and `READ_COMMITTED_SNAPSHOT` need SQL Server 2005; the setup uses a
multi-row `INSERT ... VALUES`, so run the set on **SQL Server 2008 or later**, or Azure SQL
Managed Instance. **Use a test server:** `01` creates a database called `LockDemo` and `08`
drops it. On Azure SQL Database, `READ_COMMITTED_SNAPSHOT` is already ON, so `03` won't block
unless you add `WITH (READCOMMITTEDLOCK)`.

## How to run

1. Open **two** query windows in **SSMS** or **VS Code with the MSSQL extension**: A and B.
2. Run the scripts in order, one step at a time, in the window each comment names.
3. Finish with `08-cleanup.sql`.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-window-a-setup.sql`](01-window-a-setup.sql) | WINDOW A: create the LockDemo database and the Books table | 2008 | 1:22 |
| [`02-window-a-open-transaction.sql`](02-window-a-open-transaction.sql) | WINDOW A: check a book out inside a transaction, and don't commit | 2005 | 2:31 |
| [`03-window-b-blocked-select.sql`](03-window-b-blocked-select.sql) | WINDOW B: a SELECT that waits for window A | 2005 | 2:53 |
| [`04-find-the-blocker.sql`](04-find-the-blocker.sql) | find the blocker with sys.dm_exec_requests and blocking_session_id | 2005 | 3:17 |
| [`05-window-a-finish.sql`](05-window-a-finish.sql) | WINDOW A: ROLLBACK (or COMMIT) releases the lock; KILL as a last resort | 2005 | 3:51 |
| [`06-nolock-dirty-read.sql`](06-nolock-dirty-read.sql) | gotcha: NOLOCK reads an uncommitted change that is then rolled back | 2005 | 4:20 |
| [`07-read-committed-snapshot.sql`](07-read-committed-snapshot.sql) | the fix for readers: READ_COMMITTED_SNAPSHOT returns the last committed version | 2005 | 4:57 |
| [`08-cleanup.sql`](08-cleanup.sql) | WINDOW A: drop the LockDemo database (run it only if 01 created it) | 2005 | 4:57 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:48 A library book · 1:22 The demo: two windows · 1:55 What a transaction holds · 2:31 Window A: check the book out · 2:53 Window B: waiting · 3:17 Who is blocking whom? · 3:51 ROLLBACK releases the reader · 4:20 The trap: NOLOCK dirty reads · 4:57 The fix: READ COMMITTED SNAPSHOT · 5:52 Advanced: what RCSI costs · 6:38 Advanced: the head blocker · 7:11 Advanced: versions · 7:42 Common mistakes · 8:12 Recap

## License

MIT. See [LICENSE](LICENSE).
