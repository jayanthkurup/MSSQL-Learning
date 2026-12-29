# sql-server-hashbytes-changed-rows

Companion scripts for a video on **detecting changed rows with HASHBYTES**: one hash per row, compared to load only
what changed.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** (`DROP ... IF EXISTS`), or Azure SQL Database or Managed Instance. Everything is created
in a schema called `HashDemo`, and the scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `06` in order.
3. Run `07` to remove the `HashDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-customers-and-file.sql`](01-setup-customers-and-file.sql) | yesterday's customers with a row hash, and today's file | 2016 | 1:04 |
| [`02-compare-hashes.sql`](02-compare-hashes.sql) | one hash per row: new, changed, or the same | 2016 | 1:44 |
| [`03-column-by-column.sql`](03-column-by-column.sql) | the column-by-column way misses the NULL value change | 2016 | 2:05 |
| [`04-load-what-changed.sql`](04-load-what-changed.sql) | update the changed rows, insert the new ones, in one transaction | 2016 | 2:34 |
| [`05-compare-again.sql`](05-compare-again.sql) | everything is the same now | 2016 | 2:55 |
| [`06-mark-null-before-hashing.sql`](06-mark-null-before-hashing.sql) | a NULL value and an empty string give the same hash, unless you mark the NULL value | 2016 | 3:53 |
| [`07-cleanup.sql`](07-cleanup.sql) | drops the demo tables and schema | 2016 | 4:18 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:42 A fingerprint for each row · 1:04 Yesterday's customers · 1:26 Today's file · 1:44 Compare one hash per row · 2:05 Column by column misses one · 2:34 Load only what changed · 2:55 Compare again · 3:12 Advanced: separators, NULL values, data types · 3:53 Mark the NULL value first · 4:18 Common mistakes · 4:49 Recap

## License

MIT. See [LICENSE](LICENSE).
