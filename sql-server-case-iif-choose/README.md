# sql-server-case-iif-choose

Companion scripts for a video on **CASE, IIF and CHOOSE in SQL Server**: conditional logic in a
column list, in `ORDER BY` and inside aggregates, on one small table. They show two traps that
come from evaluation order: `WHEN` branches written in the wrong order, and a `CASE` that does not
stop a divide-by-zero error when aggregates are inside it.

Watch the video: https://youtu.be/TetZZVbhCIQ

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance.
`CASE` works on every version; `IIF` and `CHOOSE` (`05`) need SQL Server 2012 or later. Everything
is created in a schema called `CaseDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `09` in order, and compare each result with the comment at the end of the script.
   One query in `08` and one in `09` **fail on purpose** (divide by zero, and a conversion error).
3. Run `10` to remove the `CaseDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders.sql`](01-setup-orders.sql) | six orders, three of them odd on purpose | 2016 | 1:28 |
| [`02-searched-case.sql`](02-searched-case.sql) | a searched CASE: bands of small, medium and large | 2008 | 2:02 |
| [`03-order-trap.sql`](03-order-trap.sql) | the first WHEN that is true wins: no order is 'large' | 2008 | 2:32 |
| [`04-simple-case-no-else.sql`](04-simple-case-no-else.sql) | a simple CASE, and NULL when there is no ELSE | 2008 | 3:11 |
| [`05-iif-and-choose.sql`](05-iif-and-choose.sql) | IIF and CHOOSE; CHOOSE returns NULL past the end of its list | 2012 | 3:49 |
| [`06-case-in-order-by.sql`](06-case-in-order-by.sql) | a sort order of your own | 2008 | 4:21 |
| [`07-case-in-aggregates.sql`](07-case-in-aggregates.sql) | several totals in one pass | 2008 | 4:52 |
| [`08-evaluation-order-trap.sql`](08-evaluation-order-trap.sql) | a WHEN guards a division row by row, but not inside an aggregate | 2008 | 5:28 |
| [`09-one-return-type.sql`](09-one-return-type.sql) | mixing text and numbers fails; make every branch the same type | 2008 | 7:00 |
| [`10-cleanup.sql`](10-cleanup.sql) | drop the CaseDemo table and schema | 2016 | 7:00 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:53 A sorting desk: the first rule that fits wins · 1:28 The demo: six orders · 2:02 A searched CASE: bands of small, medium, large · 2:32 The order trap: the first true test wins · 3:11 A simple CASE, and no ELSE · 3:49 IIF and CHOOSE: two shorter forms · 4:21 CASE in ORDER BY · 4:52 CASE inside an aggregate · 5:28 A WHEN branch guards the division, row by row · 5:59 The trap: aggregates are worked out first · 6:32 Which one should you use? · 7:00 Advanced: one CASE returns one data type · 7:39 Common mistakes · 8:04 Recap

## License

MIT. See [LICENSE](LICENSE).
