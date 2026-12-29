# sql-server-remove-hidden-characters

Companion scripts for a video on **hidden characters that break your joins**: trailing spaces, CHAR(160), carriage
returns and tabs, how to find them, and how to remove them.

Watch the video: the link is added here when the video is published.

## Requirements

**SQL Server 2017 or later** for `TRIM` and `TRANSLATE` in scripts `04` and `05`, or Azure SQL Database or Managed Instance.
Scripts `01` and `06` use `DROP ... IF EXISTS` (2016 or later). Everything is created in a schema called `HidDemo`, and the
scripts only ever drop their own objects.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to a test database.
2. Run `01` to `05` in order.
3. Run `06` to remove the `HidDemo` schema.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-codes.sql`](01-setup-codes.sql) | clean customer codes, and codes from an import file | 2016 | 0:48 |
| [`02-the-join.sql`](02-the-join.sql) | the join: only some orders find their customer | 2005 | 1:13 |
| [`03-find-hidden-characters.sql`](03-find-hidden-characters.sql) | compare lengths, and show the first odd character | 2005 | 1:33 |
| [`04-clean-and-rejoin.sql`](04-clean-and-rejoin.sql) | TRANSLATE each odd character to a space, then TRIM | 2017 | 2:13 |
| [`05-zero-width-space.sql`](05-zero-width-space.sql) | nvarchar: the zero-width space (8203) needs its own place | 2017 | 3:05 |
| [`06-cleanup.sql`](06-cleanup.sql) | drops the demo tables and schema | 2016 | 3:38 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:33 Two keys that look the same · 0:48 The demo: clean codes, messy import · 1:13 Only two orders match · 1:33 Find them: LEN, DATALENGTH, PATINDEX · 2:13 Clean them, then join again · 2:28 Advanced: LIKE, zero-width space, older versions · 3:05 The zero-width space (8203) · 3:38 Common mistakes · 4:06 Recap

## License

MIT. See [LICENSE](LICENSE).
