# sql-server-integer-division-decimal-rounding

Companion scripts for a video on **SQL integer division, decimal and rounding surprises**: why 3 / 8 is 0, divide by
zero, float, ROUND and money.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** as written (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance. The
arithmetic itself works on every version. Everything is created in a schema called `SumDemo`, and the scripts only ever
drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `07` in order (the first query in `04` fails on purpose).
3. Run `08` to remove the `SumDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-regions.sql`](01-setup-regions.sql) | a region table with integer orders and returns | 2016 | 0:59 |
| [`02-integer-division.sql`](02-integer-division.sql) | integer divided by integer gives an integer | 2005 | 1:22 |
| [`03-decimal-first.sql`](03-decimal-first.sql) | make one side a decimal before dividing | 2005 | 1:41 |
| [`04-divide-by-zero-nullif.sql`](04-divide-by-zero-nullif.sql) | divide by zero, and NULLIF | 2005 | 2:13 |
| [`05-float-vs-decimal.sql`](05-float-vs-decimal.sql) | float is approximate, decimal is exact | 2005 | 2:41 |
| [`06-rounding-cast-money.sql`](06-rounding-cast-money.sql) | ROUND, CAST to int, and money | 2005 | 3:05 |
| [`07-avg-multiply-first-round.sql`](07-avg-multiply-first-round.sql) | AVG of an int, multiply first, and ROUND's third argument | 2005 | 4:09 |
| [`08-cleanup.sql`](08-cleanup.sql) | drops the demo table and schema | 2016 | 4:43 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:42 Three cakes, eight people · 0:59 The demo: orders and returns · 1:22 int / int = int · 1:41 Make one side a decimal first · 2:13 Divide by zero: NULLIF · 2:41 float is approximate · 3:05 Rounding: ROUND, CAST and money · 3:35 Advanced: AVG, order of operations, ROUND · 4:09 AVG, multiply first, ROUND's third argument · 4:43 Common mistakes · 5:05 Recap

## License

MIT. See [LICENSE](LICENSE).
