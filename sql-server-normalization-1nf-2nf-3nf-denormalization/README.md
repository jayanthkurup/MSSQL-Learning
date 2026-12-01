# sql-server-normalization-1nf-2nf-3nf-denormalization

Companion scripts for a video on **normalization in SQL Server**: from one messy
order sheet to first, second and third normal form, the update, insert and delete anomalies
each step removes, and when deliberate denormalization (a reporting table) makes sense.

Watch the video: https://youtu.be/pSjf6Bp-9Ig

## Requirements

**SQL Server 2008 or later** (multi-row `INSERT ... VALUES`), or Azure SQL Database or Managed
Instance. The scripts create real tables in a schema called `Bakery` (foreign keys aren't
enforced on `#temp` tables), so run them in a test database. Episode 11 (constraints) starts
from the tables `08` leaves; `09` drops them.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `08` in order. Expected results are in the comments.
3. Run `09` to clean up, or keep the tables for episode 11.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-order-sheet.sql`](01-order-sheet.sql) | the starting point: one wide order sheet with a list of items in one cell | 2008 | 1:33 |
| [`02-why-it-hurts.sql`](02-why-it-hurts.sql) | questions the sheet can't answer: searching and summing inside text | 2008 | 2:07 |
| [`03-first-normal-form.sql`](03-first-normal-form.sql) | 1NF: one row per order line, one value per cell | 2008 | 3:00 |
| [`04-anomalies.sql`](04-anomalies.sql) | update, delete and insert anomalies in 1NF (rolled back) | 2008 | 3:28 |
| [`05-second-normal-form.sql`](05-second-normal-form.sql) | 2NF: Products, Orders and OrderLines | 2008 | 4:49 |
| [`06-third-normal-form.sql`](06-third-normal-form.sql) | 3NF: move customers out; refactor Orders in four steps | 2008 | 6:07 |
| [`07-joins-put-it-back.sql`](07-joins-put-it-back.sql) | joins rebuild the sheet, with order totals | 2008 | 6:48 |
| [`08-denormalized-reporting-table.sql`](08-denormalized-reporting-table.sql) | when to stop: a rebuildable DailySales reporting table | 2008 | 7:21 |
| [`09-cleanup.sql`](09-cleanup.sql) | drop the Bakery tables and schema (skip it before episode 11) | 2008 | 7:21 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:55 A bakery's order sheet · 1:33 The demo: the sheet as a table · 2:07 Why it hurts: searching inside text · 2:40 1NF as a diagram: before and after · 3:00 First normal form · 3:28 Update anomaly · 4:00 Delete and insert anomalies · 4:32 2NF as a diagram: before and after · 4:49 Second normal form: the whole key · 5:22 2NF: three tables · 5:52 3NF as a diagram: before and after · 6:07 Third normal form: Customers · 6:48 Joins put it back together · 7:21 When to stop: a reporting table · 8:21 Advanced: keys and indexes · 9:12 Advanced: beyond 3NF, and versions · 9:55 Common mistakes · 10:25 Recap

## License

MIT. See [LICENSE](LICENSE).
