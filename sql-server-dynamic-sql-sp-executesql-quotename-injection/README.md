# sql-server-dynamic-sql-sp-executesql-quotename-injection

Companion scripts for a video on **dynamic SQL done safely in SQL Server**: EXEC with
string concatenation, a live SQL injection on a harmless demo schema (OR 1 = 1, then UNION ALL
reading another table), the fix with `sp_executesql` and parameters, `QUOTENAME` and a catalog
check for object names, and a safe dynamic PIVOT.

Watch the video: https://youtu.be/5uJYg4Iujok

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance.
`06` (dynamic PIVOT) needs **SQL Server 2017 or later** for `STRING_AGG`.

**Safe to run:** everything is created in its own schema, `DynSqlDemo`, and the scripts only
create, read and drop its three tables. The injection in `03` only reads rows. Use a test
database anyway.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`, then `02` to `06`, each as one batch. Turn on the Messages tab: every script
   PRINTs the statement it builds, so you can see exactly what runs.
3. Run `07` to remove the `DynSqlDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-demo-schema.sql`](01-setup-demo-schema.sql) | the DynSqlDemo schema: customers, staff salaries and sales | 2016 | 1:38 |
| [`02-exec-concatenation.sql`](02-exec-concatenation.sql) | EXEC with string concatenation (and PRINT @sql) | 2008 | 2:10 |
| [`03-sql-injection.sql`](03-sql-injection.sql) | SQL injection: OR 1 = 1, then UNION ALL reading another table (reads only) | 2008 | 2:35 |
| [`04-sp-executesql-parameters.sql`](04-sp-executesql-parameters.sql) | the fix: sp_executesql with a parameter | 2008 | 3:54 |
| [`05-quotename-object-names.sql`](05-quotename-object-names.sql) | object names: COL_LENGTH check and QUOTENAME | 2008 | 4:46 |
| [`06-dynamic-pivot.sql`](06-dynamic-pivot.sql) | dynamic PIVOT: the column list from the data, with QUOTENAME and STRING_AGG | 2017 | 5:29 |
| [`07-cleanup.sql`](07-cleanup.sql) | drop the DynSqlDemo tables and schema | 2016 | 5:29 |

Video chapters: 0:00 Intro · 0:10 Overview · 1:00 A form letter, with blanks · 1:38 The demo: customers, staff and sales · 2:10 EXEC with string concatenation · 2:35 Injection 1: OR 1 = 1 · 3:00 Injection 2: UNION ALL reads another table · 3:28 What SQL Server actually received · 3:54 The fix: sp_executesql with a parameter · 4:46 Object names: a catalog check, then QUOTENAME · 5:29 Dynamic PIVOT, built safely · 6:04 Advanced: QUOTENAME limits, Unicode, permissions · 6:49 Common mistakes · 7:15 Recap

## License

MIT. See [LICENSE](LICENSE).
