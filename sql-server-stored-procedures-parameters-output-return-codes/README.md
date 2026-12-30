# sql-server-stored-procedures-parameters-output-return-codes

Companion scripts for a video on **stored procedures in SQL Server**: parameters and
defaults, SET NOCOUNT ON, OUTPUT parameters, return codes, and episode 12's error-handling pattern
(XACT_ABORT, TRY...CATCH, THROW) inside a procedure.

Watch the video: https://youtu.be/xeuNu7dPedo

## Requirements

**SQL Server 2016 SP1 or later** (for `CREATE OR ALTER`), or Azure SQL Database or Managed
Instance. The scripts create two real tables and two procedures in a schema called `Bakery`. `01`
rebuilds the tables (and drops earlier episodes' versions of them), so you don't need the earlier
episodes' scripts first.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`, then `02` to `06` in order, one batch (up to each `GO`) at a time. The error in `06`
   is deliberate.
3. Run `07` to clean up.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders.sql`](01-setup-orders.sql) | the bakery's Orders and OrderLines, and order 1001 with three lines | 2008 | 1:17 |
| [`02-first-procedure.sql`](02-first-procedure.sql) | CREATE OR ALTER PROCEDURE with a parameter, a default and SET NOCOUNT ON | 2016 SP1 | 1:41 |
| [`03-calling-with-parameters.sql`](03-calling-with-parameters.sql) | EXEC with named parameters, a default, and by position | 2008 | 2:10 |
| [`04-addorder-output-return.sql`](04-addorder-output-return.sql) | a procedure with an OUTPUT parameter, return codes and episode 12's error-handling pattern | 2016 SP1 | 3:28 |
| [`05-return-code-and-output.sql`](05-return-code-and-output.sql) | capture the return code and the OUTPUT value at the call | 2008 | 4:26 |
| [`06-when-it-fails.sql`](06-when-it-fails.sql) | the error reaches the caller's TRY...CATCH; nothing is half saved | 2008 | 5:26 |
| [`07-cleanup.sql`](07-cleanup.sql) | delete the test order (commented drops for the procedures and tables) | 2008 | 5:55 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:49 Why a procedure? · 1:17 The demo: the bakery's orders · 1:41 GetOrderLines: parameters and a default · 2:10 Calling it: named, with a default · 2:35 @MinQty = 2, then by position · 3:02 SET NOCOUNT ON · 3:28 AddOrder: OUTPUT and a return code · 3:58 AddOrder: episode 12's pattern inside · 4:26 The caller: return code and OUTPUT · 4:49 The trap: the same order again · 5:26 When it fails · 5:55 Nothing half saved · 6:14 Advanced: plan reuse and versions · 6:52 Common mistakes · 7:19 Recap

## License

MIT. See [LICENSE](LICENSE).
