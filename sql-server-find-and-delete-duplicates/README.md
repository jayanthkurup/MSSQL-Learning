# sql-server-find-and-delete-duplicates

Companion scripts for a video on **finding and deleting duplicate rows** with `ROW_NUMBER` and a CTE, and
then keeping them out with a unique constraint.

Watch the video: https://youtu.be/GJ4CvH9PdcE

## Requirements

**SQL Server 2016 or later**, or Azure SQL Database or Managed Instance. Everything is created in a schema
called `DupDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `04` in order.
3. Run `05` in two steps: first everything above the line `COMMIT TRANSACTION;`. Look at the rows. Then run
   `COMMIT TRANSACTION;`, or `ROLLBACK TRANSACTION;` if something is wrong.
4. Run `06` and `07`. Script `07` **fails on purpose**.
5. Run `08` to remove the `DupDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-contacts.sql`](01-setup-contacts.sql) | seven contacts, four real people | 2016 | 1:17 |
| [`02-count-the-copies.sql`](02-count-the-copies.sql) | which emails appear more than once | 2005 | 1:43 |
| [`03-number-the-copies.sql`](03-number-the-copies.sql) | ROW_NUMBER, newest first | 2005 | 2:03 |
| [`04-look-first.sql`](04-look-first.sql) | the rows that would go | 2005 | 2:30 |
| [`05-delete-in-a-transaction.sql`](05-delete-in-a-transaction.sql) | delete through the CTE, check, commit | 2005 | 2:52 |
| [`06-unique-constraint.sql`](06-unique-constraint.sql) | a rule that keeps them out | 2005 | 3:25 |
| [`07-new-copy-is-refused.sql`](07-new-copy-is-refused.sql) | fails on purpose: Msg 2627 | 2005 | 3:25 |
| [`08-cleanup.sql`](08-cleanup.sql) | drop the DupDemo table and schema | 2016 | 3:25 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:45 Copies of a letter on a desk · 1:17 The demo: seven contacts, four real people · 1:43 Which emails appear more than once? · 2:03 Number the copies, newest first · 2:30 Look first: the rows that would go · 2:52 Delete them inside a transaction · 3:25 Keep them out: a unique constraint · 3:50 Which copy is the right one? · 4:19 Advanced: foreign keys, collation, large tables · 5:08 Common mistakes · 5:35 Recap

## License

MIT. See [LICENSE](LICENSE).
