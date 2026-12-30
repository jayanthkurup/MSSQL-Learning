# sql-server-output-clause-inserted-deleted-identity

Companion scripts for a video on **the OUTPUT clause in SQL Server**: the `inserted`
and `deleted` virtual tables, getting new identity values back from a multi-row insert (and why
`SCOPE_IDENTITY()` isn't enough), old and new values from an UPDATE, OUTPUT INTO an audit table,
the rows a DELETE removed, and the rules for OUTPUT INTO targets.

Watch the video: https://youtu.be/6ALhdgFCSaw

## Requirements

**SQL Server 2008 or later** (OUTPUT is 2005+; the multi-row `VALUES` lists and `datetime2` are
2008+), or Azure SQL Database or Managed Instance. Everything is created in a schema called
`Stock`, and the scripts only ever drop `Stock`'s own objects, so use a test database.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01`, then `02` to `06` in order, once each: every script's expected IDs and prices assume
   the ones before it ran once. To start again, run `01`.
3. Run `07` to remove the `Stock` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-products.sql`](01-setup-products.sql) | the Stock schema: three products and an empty price audit table | 2008 | 1:19 |
| [`02-insert-output.sql`](02-insert-output.sql) | INSERT ... OUTPUT inserted: the new rows with their identity values | 2008 | 1:46 |
| [`03-multi-row-identity.sql`](03-multi-row-identity.sql) | a multi-row insert: SCOPE_IDENTITY() returns one ID, OUTPUT INTO a table variable gets them all | 2008 | 2:17 |
| [`04-update-output.sql`](04-update-output.sql) | UPDATE ... OUTPUT deleted and inserted: old and new values | 2005 | 2:58 |
| [`05-output-into-audit.sql`](05-output-into-audit.sql) | OUTPUT INTO an audit table: the change and its record in one statement | 2005 | 3:23 |
| [`06-delete-output.sql`](06-delete-output.sql) | DELETE ... OUTPUT deleted: the rows you removed | 2005 | 3:52 |
| [`07-cleanup.sql`](07-cleanup.sql) | drop the Stock schema's tables and the schema | 2005 | 3:52 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:47 A receipt from the till · 1:19 The demo: three products and an audit table · 1:46 INSERT … OUTPUT inserted · 2:17 The trap: SCOPE_IDENTITY after a multi-row insert · 2:58 UPDATE: before and after · 3:23 OUTPUT INTO an audit table · 3:52 DELETE … OUTPUT deleted · 4:14 Advanced: the rules · 4:49 Advanced: rollback, @@IDENTITY, versions · 5:26 Common mistakes · 5:55 Recap

## License

MIT. See [LICENSE](LICENSE).
