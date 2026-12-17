# sql-server-null-isnull-coalesce-nullif

Companion scripts for a video on **NULL handling in SQL Server**: why a `<>` filter silently drops
rows, the `IS NULL` test, and the three functions `ISNULL`, `COALESCE` and `NULLIF`, on one small
table. They show `ISNULL` cutting a replacement text to its first argument's type, `NULLIF`
avoiding a divide-by-zero error, and aggregates skipping NULLs.

Watch the video: https://youtu.be/SYhYBQ7t0aE

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance.
`09` (`IS DISTINCT FROM`) needs **SQL Server 2022 or later**. Everything is created in a schema
called `NullDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `09` in order, and compare each result with the comment at the end of the script.
   The first query in `06` **fails on purpose** with a divide-by-zero error.
3. Run `10` to remove the `NullDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-customers.sql`](01-setup-customers.sql) | five customers, with NULLs in country, phone, mobile and discount | 2016 | 1:23 |
| [`02-not-equal-loses-a-row.sql`](02-not-equal-loses-a-row.sql) | WHERE Country <> 'UK' drops the customer whose country is NULL | 2008 | 1:50 |
| [`03-equals-null-vs-is-null.sql`](03-equals-null-vs-is-null.sql) | = NULL finds nothing; IS NULL is the test | 2008 | 2:15 |
| [`04-the-fix.sql`](04-the-fix.sql) | say what should happen to the NULLs: OR Country IS NULL | 2008 | 2:42 |
| [`05-isnull-vs-coalesce.sql`](05-isnull-vs-coalesce.sql) | ISNULL cuts the text to its first argument's type; COALESCE doesn't | 2008 | 3:03 |
| [`06-nullif-divide-by-zero.sql`](06-nullif-divide-by-zero.sql) | a divide-by-zero error, then NULLIF to avoid it | 2008 | 4:22 |
| [`07-aggregates-skip-nulls.sql`](07-aggregates-skip-nulls.sql) | COUNT(*) vs COUNT(column), and two different averages | 2008 | 4:52 |
| [`08-isnull-result-not-null.sql`](08-isnull-result-not-null.sql) | SELECT INTO: ISNULL's column is NOT NULL, COALESCE's is nullable | 2008 | 5:51 |
| [`09-is-distinct-from.sql`](09-is-distinct-from.sql) | IS DISTINCT FROM treats NULL as a value | 2022 | 6:25 |
| [`10-cleanup.sql`](10-cleanup.sql) | drop the NullDemo table and schema | 2016 | 6:25 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:50 True, false, and unknown · 1:23 The demo: five customers, with gaps · 1:50 The trap: not equal to 'UK' loses a row · 2:15 = NULL finds nothing; IS NULL is the test · 2:42 The fix: say what happens to the NULLs · 3:03 ISNULL vs COALESCE: the data type surprise · 3:51 COALESCE: the first value that isn't NULL · 4:22 NULLIF and divide by zero · 4:52 Aggregates skip NULLs · 5:24 Which one should you use? · 5:51 Advanced: ISNULL's result is NOT NULL · 6:25 Advanced: IS DISTINCT FROM (SQL Server 2022) · 6:59 Common mistakes · 7:25 Recap

## License

MIT. See [LICENSE](LICENSE).
