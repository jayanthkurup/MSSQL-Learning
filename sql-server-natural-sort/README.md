# sql-server-natural-sort

Companion scripts for a video on **natural sort in SQL Server**: Item2 before Item10, and version numbers like 1.9
before 1.10.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2016 or later** as written (`DROP ... IF EXISTS` in scripts `01` and `07`), or Azure SQL Database or
Managed Instance. The sorting itself works on every version, except `hierarchyid` in `06`, which needs 2008. Everything is created in a schema called `SortDemo`, and the
scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `06` in order.
3. Run `07` to remove the `SortDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-names-and-versions.sql`](01-setup-names-and-versions.sql) | item names and version numbers stored as text | 2016 | 0:59 |
| [`02-plain-order-by.sql`](02-plain-order-by.sql) | a plain ORDER BY sorts text character by character | 2005 | 1:19 |
| [`03-split-text-and-number.sql`](03-split-text-and-number.sql) | split the text and the number, and sort by each | 2005 | 1:39 |
| [`04-version-numbers.sql`](04-version-numbers.sql) | version numbers: sort each part as a number | 2005 | 2:09 |
| [`05-names-with-no-digits.sql`](05-names-with-no-digits.sql) | names with no digits: add a zero inside PATINDEX | 2005 | 3:30 |
| [`06-versions-as-hierarchyid.sql`](06-versions-as-hierarchyid.sql) | any number of parts: sort versions as hierarchyid paths | 2008 | 3:53 |
| [`07-cleanup.sql`](07-cleanup.sql) | drops the demo tables and schema | 2016 | 4:15 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:38 A clerk who reads one character at a time · 0:59 The demo: names and versions · 1:19 A plain ORDER BY · 1:39 Split the text and the number · 2:09 Versions have the same problem · 2:27 PARSENAME: each part as a number · 2:50 Advanced: no digits, LEN shortcut, hierarchyid · 3:30 Names with no digits · 3:53 Versions as hierarchyid paths · 4:15 Common mistakes · 4:37 Recap

## License

MIT. See [LICENSE](LICENSE).
