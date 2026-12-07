# sql-server-constraints-primary-foreign-key-check-unique-default

Companion scripts for a video on **constraints and data integrity in SQL Server**:
primary keys, foreign keys with ON DELETE CASCADE, CHECK, UNIQUE and DEFAULT, on the bakery's
tables from episode 10, plus two gotchas (CHECK lets NULL through; UNIQUE allows one NULL) and
trusted vs untrusted constraints.

Watch the video: https://www.youtube.com/playlist?list=PLFLWKn74Ke8dMer9p8g7Ij95Y_0u3to6M (series playlist; the direct link is added once the video is public)

## Requirements

**SQL Server 2008 or later**, or Azure SQL Database or Managed Instance. The scripts create real
tables in a schema called `Bakery` (foreign keys aren't enforced on `#temp` tables). `01` rebuilds
the tables, so you don't need episode 10's scripts first.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`, then `02` to `08` in order. The failing statements are deliberate. `09` needs two query windows (two sessions): its header says which part runs in which window.
3. Run `09` to clean up.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-tables-with-constraints.sql`](01-setup-tables-with-constraints.sql) | the bakery's tables from episode 10, rebuilt with named constraints | 2008 | 1:32 |
| [`02-primary-key.sql`](02-primary-key.sql) | PRIMARY KEY: a duplicate key fails (Msg 2627) | 2008 | 2:38 |
| [`03-foreign-key.sql`](03-foreign-key.sql) | FOREIGN KEY: an orphan insert and an in-use delete both fail (Msg 547) | 2008 | 3:05 |
| [`04-on-delete-cascade.sql`](04-on-delete-cascade.sql) | ON DELETE CASCADE: deleting an order deletes its lines | 2008 | 3:59 |
| [`05-check-and-null.sql`](05-check-and-null.sql) | CHECK: a rule every row passes, and why NULL slips through | 2008 | 4:33 |
| [`06-unique-and-filtered-index.sql`](06-unique-and-filtered-index.sql) | UNIQUE: duplicates fail; only one NULL, so a filtered unique index for optional columns | 2008 | 5:33 |
| [`07-default.sql`](07-default.sql) | DEFAULT: a value when none is given | 2008 | 6:39 |
| [`08-trusted-constraints.sql`](08-trusted-constraints.sql) | NOCHECK makes a constraint untrusted; WITH CHECK CHECK re-validates it | 2008 | 7:05 |
| [`09-temp-table-constraint-names.sql`](09-temp-table-constraint-names.sql) | named constraints on temp tables: two sessions clash (Msg 2714, then 1750); leave them unnamed | 2008 | 8:27 |
| [`10-cleanup.sql`](10-cleanup.sql) | drop the Bakery tables and schema | 2008 | 7:05 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:57 The bakery's house rules · 1:32 The demo: tables with constraints · 2:04 Name every constraint · 2:38 PRIMARY KEY: no duplicates · 3:05 FOREIGN KEY: no orphans · 3:32 FOREIGN KEY: the other direction · 3:59 ON DELETE CASCADE · 4:33 CHECK: a rule every row passes · 5:00 Trap 1: NULL passes a CHECK · 5:33 UNIQUE: one customer per email · 5:59 Trap 2: UNIQUE allows one NULL · 6:39 DEFAULT · 7:05 Advanced: trusted constraints · 7:42 Advanced: why trust matters · 8:27 Advanced: named constraints on temp tables · 9:07 Advanced: the unnamed fix · 9:40 Common mistakes · 10:12 Recap

## License

MIT. See [LICENSE](LICENSE).
