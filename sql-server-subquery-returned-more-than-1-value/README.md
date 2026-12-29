# sql-server-subquery-returned-more-than-1-value

Companion scripts for a video on **"Subquery returned more than 1 value"**: why a query that worked yesterday fails
today, how to find the rows behind it, and safer ways to write the subquery.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** as written (`DROP ... IF EXISTS` in scripts `01` and `09`), or Azure SQL Database or
Managed Instance. The queries themselves work on every version, except the filtered index in `08`, which needs 2008. Everything is created in a schema called `SubDemo`, and
the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `08` in order (`03`, the first query in `06` and the insert in `08` fail on purpose).
3. Run `09` to remove the `SubDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-customers-and-addresses.sql`](01-setup-customers-and-addresses.sql) | customers, and one address each | 2016 | 0:52 |
| [`02-scalar-subquery-works.sql`](02-scalar-subquery-works.sql) | a scalar subquery: one city per customer, so it works | 2005 | 1:09 |
| [`03-ben-moves-query-fails.sql`](03-ben-moves-query-fails.sql) | Ben moves to Hull: the same query now fails | 2005 | 1:23 |
| [`04-find-duplicates.sql`](04-find-duplicates.sql) | find the customers with more than one row | 2005 | 1:46 |
| [`05-the-real-rule.sql`](05-the-real-rule.sql) | fix it with the real rule: the current address | 2005 | 2:08 |
| [`06-equals-vs-in.sql`](06-equals-vs-in.sql) | in a WHERE clause, = needs one value; IN takes a list | 2005 | 2:23 |
| [`07-top-1-outer-apply.sql`](07-top-1-outer-apply.sql) | one row by a rule: OUTER APPLY with TOP (1) and ORDER BY | 2005 | 3:18 |
| [`08-filtered-unique-index.sql`](08-filtered-unique-index.sql) | stop it at the source: one current address per customer | 2008 | 3:45 |
| [`09-cleanup.sql`](09-cleanup.sql) | drops the demo tables and schema | 2016 | 4:13 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:35 A form with one box · 0:52 The demo: one address each · 1:09 A scalar subquery that works · 1:23 Ben moves: Msg 512 · 1:46 Find the rows behind it · 2:08 Add the real rule · 2:23 In a WHERE clause: = or IN · 2:42 Advanced: MAX, TOP (1), APPLY, unique index · 3:18 OUTER APPLY with TOP (1) · 3:45 A filtered unique index · 4:13 Common mistakes · 4:34 Recap

## License

MIT. See [LICENSE](LICENSE).
