# sql-server-triggers

Companion scripts for a video on **triggers**: the mistake that loses rows, the fix, a rule that compares the old
and the new value, an `INSTEAD OF` trigger that hides a row, and then a database DDL trigger, a server trigger and a
logon trigger, with the way back in through the DAC.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 SP1 or later** (`CREATE OR ALTER`), or Azure SQL Database or Managed Instance for `01` to `08`,
`12` and `13`. The server and logon triggers (`09` to `11`) need SQL Server or Azure SQL Managed Instance (Azure SQL
Database has only database triggers) and the **CONTROL SERVER** permission: without it, creating them fails with error
2104. Run those on a test server of your own. Everything else is created in a schema called `TriggerDemo`, and the
scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `04` in order.
3. Run `05`. Its first statement **fails on purpose**, and then you see that no price has changed.
4. Run `06` and `07`. Then run `08`: the drop **fails on purpose**, and both tables are still there.
5. On a test server where you have CONTROL SERVER, run `09` and `10`. For `10`, open a **new** query window logged
   in as `demo`, the login the trigger checks (or first change that name in `10` to a test login of your own), and
   run its `SELECT` again: the new session gets the value. Before you create any logon trigger,
   make sure you know how to reach the dedicated administrator connection (DAC): a logon trigger that fails
   refuses every login, and the DAC is the way back in.
6. Run `11` to drop both server triggers, `12` to list the triggers, and `13` to remove the `TriggerDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-products-and-log.sql`](01-setup-products-and-log.sql) | three products, and an empty price log | 2016 | 1:39 |
| [`02-trigger-for-one-row.sql`](02-trigger-for-one-row.sql) | the trap: three changes, one log row | 2016 SP1 | 2:13 |
| [`03-trigger-for-all-rows.sql`](03-trigger-for-all-rows.sql) | the fix: join inserted to deleted | 2016 SP1 | 2:38 |
| [`04-price-limit-trigger.sql`](04-price-limit-trigger.sql) | a rule that compares old and new | 2016 SP1 | 3:12 |
| [`05-one-bad-row.sql`](05-one-bad-row.sql) | fails on purpose: error 50001, and nothing changes | 2016 | 3:12 |
| [`06-instead-of-delete.sql`](06-instead-of-delete.sql) | hide the row instead of deleting it | 2016 SP1 | 4:14 |
| [`07-database-trigger.sql`](07-database-trigger.sql) | a database DDL trigger that protects the TriggerDemo tables | 2016 SP1 | 5:37 |
| [`08-try-to-drop-a-table.sql`](08-try-to-drop-a-table.sql) | fails on purpose: error 50002, and both tables stay | 2005 | 5:37 |
| [`09-server-trigger.sql`](09-server-trigger.sql) | a server trigger that reports new and dropped databases | 2016 SP1 (SQL Server or MI, CONTROL SERVER) | 6:03 |
| [`10-logon-trigger.sql`](10-logon-trigger.sql) | a logon trigger that sets a session value (and, as a comment, one that limits sessions) | 2016 SP1 (SQL Server or MI, CONTROL SERVER) | 6:33 |
| [`11-drop-server-triggers.sql`](11-drop-server-triggers.sql) | drop both server triggers, and check that none is left | 2016 (SQL Server or MI, CONTROL SERVER) | 8:50 |
| [`12-list-the-triggers.sql`](12-list-the-triggers.sql) | sys.triggers for the table and the database | 2005 | 9:30 |
| [`13-cleanup.sql`](13-cleanup.sql) | drop the database trigger and the TriggerDemo schema | 2016 | 9:30 |

Video chapters: 0:00 Intro · 0:10 Overview · 1:08 A doorbell · 1:39 The demo: three products and an empty log · 2:13 The trap: a trigger for one row · 2:38 The fix: treat them as tables · 3:12 A rule: not more than half · 3:43 Everything was undone · 4:14 INSTEAD OF: replace the statement · 4:41 Three more kinds: database, server, logon · 5:37 A database trigger protects the tables · 6:03 A server trigger: new and dropped databases · 6:33 A logon trigger runs at every login · 7:02 A new window logs in again · 7:12 A logon trigger that refuses a login · 7:43 The way back in: the DAC · 8:50 Drop both server triggers · 9:03 When should you use a trigger? · 9:30 Advanced: no rows, UPDATE(), hidden triggers · 10:25 Common mistakes · 10:55 Recap

## License

MIT. See [LICENSE](LICENSE).
