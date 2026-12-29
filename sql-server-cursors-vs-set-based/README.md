# sql-server-cursors-vs-set-based

Companion scripts for a video on **cursors, loops and set-based statements**: the same job written four ways,
with the time for each, and one job where a loop is the right tool.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** (setup and cleanup use `DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance.
Everything is created in a schema called `LoopDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `05` in order, and compare the milliseconds. `02` and `04` are slow on purpose.
3. Run `06`. It updates the statistics of the two demo tables, and it prints each command.
4. Run `07` to remove the `LoopDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders.sql`](01-setup-orders.sql) | 5,000 orders without a discount | 2016 | 1:25 |
| [`02-cursor.sql`](02-cursor.sql) | row by row, with the time it takes (slow) | 2008 | 1:51 |
| [`03-one-statement.sql`](03-one-statement.sql) | the same rule in one UPDATE | 2008 | 2:17 |
| [`04-while-loop.sql`](04-while-loop.sql) | no cursor, and just as slow | 2008 | 2:38 |
| [`05-loop-in-one-transaction.sql`](05-loop-in-one-transaction.sql) | the same loop with a single commit | 2008 | 2:56 |
| [`06-one-command-per-table.sql`](06-one-command-per-table.sql) | a good use for a cursor | 2008 | 4:06 |
| [`07-cleanup.sql`](07-cleanup.sql) | drop the LoopDemo tables and schema | 2016 | 4:06 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:51 Moving a box of books · 1:25 The demo: 5,000 orders · 1:51 Row by row: a cursor · 2:17 The same rule in one statement · 2:38 A WHILE loop is no better · 2:56 The same loop in one transaction · 3:40 How to rewrite a loop · 4:06 A good use: one command for each table · 4:42 Which one should you use? · 5:10 Advanced: LOCAL, FAST_FORWARD, hidden loops · 5:58 Common mistakes · 6:21 Recap

## License

MIT. See [LICENSE](LICENSE).
