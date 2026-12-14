# sql-server-exists-vs-in-vs-join-not-in-null

Companion scripts for a video on **EXISTS vs IN vs JOIN in SQL Server**: three ways to ask
whether a matching row exists, run on the same five customers and seven orders. A JOIN repeats
customers, IN and EXISTS return each one once, and NOT IN returns no rows at all when its list
contains a NULL, where NOT EXISTS gives the right answer.

Watch the video: https://youtu.be/BgR5MdBIJno

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance.
The queries in `02` to `07` work on any version. Everything is created in a schema called
`MatchDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `07` in order, and compare each result with the comment at the end of the script.
3. Run `08` to remove the `MatchDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-customers-orders.sql`](01-setup-customers-orders.sql) | five customers and seven orders, one of them with a NULL customer | 2016 | 1:28 |
| [`02-join-repeats-rows.sql`](02-join-repeats-rows.sql) | a JOIN returns one row for each match: six rows for three customers | 2008 | 1:59 |
| [`03-in.sql`](03-in.sql) | IN: one row per customer | 2008 | 2:30 |
| [`04-exists.sql`](04-exists.sql) | EXISTS: one row per customer | 2008 | 2:49 |
| [`05-not-in-null-trap.sql`](05-not-in-null-trap.sql) | NOT IN against a list that contains a NULL: no rows | 2008 | 3:15 |
| [`06-not-exists.sql`](06-not-exists.sql) | NOT EXISTS: the customers who have never ordered | 2008 | 3:47 |
| [`07-two-other-ways.sql`](07-two-other-ways.sql) | NOT IN with the NULLs filtered out, and LEFT JOIN ... IS NULL | 2008 | 4:33 |
| [`08-cleanup.sql`](08-cleanup.sql) | drop the MatchDemo tables and schema | 2016 | 4:33 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:53 A check, or a pairing · 1:28 The demo: five customers, seven orders · 1:59 JOIN: six rows for three customers · 2:30 IN: one row per customer · 2:49 EXISTS: one row per customer · 3:15 NOT IN returns nothing: the NULL trap · 3:47 NOT EXISTS: the right answer · 4:33 Two other ways that work · 4:58 Which one should you use? · 5:25 Advanced: IN and EXISTS get the same plan · 6:05 Advanced: NOT IN's plan, the select list, several columns · 6:40 Common mistakes · 7:07 Recap

## License

MIT. See [LICENSE](LICENSE).
