# sql-server-error-handling-try-catch-xact-abort-throw

Companion scripts for a video on **error handling in SQL Server transactions**:
why an error can leave half your work committed, SET XACT_ABORT ON, TRY...CATCH, XACT_STATE(),
and THROW versus RAISERROR, ending with a pattern that leaves nothing half saved and no
transaction open.

Watch the video: https://www.youtube.com/playlist?list=PLFLWKn74Ke8dMer9p8g7Ij95Y_0u3to6M (series playlist; the direct link is added once the video is public)

## Requirements

**SQL Server 2012 or later** (for `THROW`), or Azure SQL Database or Managed Instance. The scripts
create two real tables in a schema called `Bakery`. `01` rebuilds them (and drops episode 10 and
11's versions of them), so you don't need the earlier episodes' scripts first.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`, then `02` to `05` in order, one batch (up to each `GO`) at a time. The errors are
   deliberate: the comment above each says which one to expect.
3. Run `06` to clean up.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders.sql`](01-setup-orders.sql) | the bakery's Orders and OrderLines, with the CHECK (Qty > 0) from episode 11 | 2008 | 1:24 |
| [`02-the-trap-half-saved.sql`](02-the-trap-half-saved.sql) | the trap: with XACT_ABORT OFF an error stops one statement, and COMMIT keeps half an order | 2008 | 1:54 |
| [`03-xact-abort-on.sql`](03-xact-abort-on.sql) | SET XACT_ABORT ON: any error rolls back the whole transaction | 2008 | 2:45 |
| [`04-try-catch-pattern.sql`](04-try-catch-pattern.sql) | the pattern: XACT_ABORT ON + TRY...CATCH + XACT_STATE() + THROW; nothing left open | 2012 | 3:17 |
| [`05-throw-vs-raiserror.sql`](05-throw-vs-raiserror.sql) | THROW re-raises the original error, RAISERROR doesn't; raising your own errors | 2012 | 4:55 |
| [`06-cleanup.sql`](06-cleanup.sql) | delete the half-saved order and reset XACT_ABORT | 2008 | 5:55 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:54 All or nothing · 1:24 The demo: orders with a CHECK · 1:54 The trap: XACT_ABORT OFF · 2:23 Half an order was saved · 2:45 SET XACT_ABORT ON · 3:17 The pattern: TRY, CATCH, THROW · 3:57 Nothing left behind · 4:22 XACT_STATE values · 4:55 Trap 2: re-raising with RAISERROR · 5:22 THROW re-raises the original · 5:55 Your own errors · 6:26 Advanced: limits and retries · 7:14 Advanced: versions · 7:46 Common mistakes · 8:14 Recap

## License

MIT. See [LICENSE](LICENSE).
