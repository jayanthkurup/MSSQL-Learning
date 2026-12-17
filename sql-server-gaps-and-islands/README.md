# sql-server-gaps-and-islands

Companion scripts for a video on **gaps and islands**: finding missing numbers, streaks and merged date
ranges with window functions.

Watch the video: https://youtu.be/YMG19QzaIPM

## Requirements

**SQL Server 2016 or later**, or Azure SQL Database or Managed Instance. Everything is created in a schema
called `IslandDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`, then `02` to `07` in any order.
3. Run `08` to remove the `IslandDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-invoices-logins-bookings.sql`](01-setup-invoices-logins-bookings.sql) | three small tables | 2016 | 1:15 |
| [`02-gaps-missing-numbers.sql`](02-gaps-missing-numbers.sql) | missing invoice numbers as ranges | 2012 | 1:44 |
| [`03-islands-the-label.sql`](03-islands-the-label.sql) | the date minus a row number | 2008 | 2:14 |
| [`04-islands-group-the-streaks.sql`](04-islands-group-the-streaks.sql) | one row per streak (a repeated day breaks one) | 2008 | 2:47 |
| [`05-islands-remove-repeats.sql`](05-islands-remove-repeats.sql) | the same with repeated days removed | 2008 | 3:14 |
| [`06-mark-starts-and-count.sql`](06-mark-starts-and-count.sql) | streaks that allow a short break | 2012 | 3:44 |
| [`07-overlapping-ranges.sql`](07-overlapping-ranges.sql) | merge overlapping bookings | 2012 | 4:14 |
| [`08-cleanup.sql`](08-cleanup.sql) | drop the IslandDemo tables and schema | 2016 | 4:14 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:48 Stepping stones: what an island shares · 1:15 The demo: invoices, logins and bookings · 1:44 Gaps: look at the next row · 2:14 Islands: the date minus a row number · 2:47 Group by the label · 3:14 Remove repeated days first · 3:44 Another way: mark each start, then count · 4:14 Overlapping date ranges · 4:43 Which method should you use? · 5:11 Advanced: indexes, ROWS and touching ranges · 5:56 Common mistakes · 6:25 Recap

## License

MIT. See [LICENSE](LICENSE).
