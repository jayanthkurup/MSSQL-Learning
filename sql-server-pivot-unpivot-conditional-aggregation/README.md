# sql-server-pivot-unpivot-conditional-aggregation

Companion scripts for a video on **PIVOT, UNPIVOT and conditional aggregation in SQL
Server**: turning rows into columns and back, the PIVOT trap of extra grouping columns,
`SUM(CASE ...)` as the often clearer alternative, how UNPIVOT drops NULLs (and how CROSS APPLY with
VALUES keeps them), and the fixed column list.

Watch the video: https://www.youtube.com/playlist?list=PLFLWKn74Ke8dMer9p8g7Ij95Y_0u3to6M (series playlist; the direct link is added once the video is public)

## Requirements

**SQL Server 2008 or later** (PIVOT and UNPIVOT are 2005+; the multi-row `VALUES` lists are
2008+), or Azure SQL Database or Managed Instance. Everything uses two **temp tables** (`#Sales`
and `#Targets`), so nothing is created in your database.

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**.
2. Run `01` to create the temp tables. Temp tables belong to that session, so run `02` to `08`
   **in the same query window**: paste each one into that window and run it. Each script's
   comments show the expected result. Opening a file with File > Open (or a double-click) gives
   it a new window and a new session, where the temp tables don't exist (Msg 208, "Invalid
   object name '#Sales'"): paste instead, or run `01` in that window first.
3. Run `09` to clean up, or just close the window.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-sales-and-targets.sql`](01-setup-sales-and-targets.sql) | the #Sales (ten sales) and #Targets (one column per quarter) temp tables | 2008 | 1:15 |
| [`02-pivot.sql`](02-pivot.sql) | PIVOT on a derived table: quarters become columns, gaps are NULL | 2005 | 1:46 |
| [`03-pivot-trap-extra-columns.sql`](03-pivot-trap-extra-columns.sql) | PIVOT straight on the table: every other column is grouped on | 2005 | 2:17 |
| [`04-conditional-aggregation.sql`](04-conditional-aggregation.sql) | SUM(CASE ...): the same report, with zeros and a total | 2005 | 2:50 |
| [`05-several-aggregates.sql`](05-several-aggregates.sql) | COUNT(CASE ...) and SUM(CASE ...) side by side | 2005 | 3:31 |
| [`06-unpivot.sql`](06-unpivot.sql) | UNPIVOT: columns back to rows, and the NULL that disappears | 2005 | 4:08 |
| [`07-cross-apply-values.sql`](07-cross-apply-values.sql) | CROSS APPLY (VALUES ...): unpivot and keep the NULLs | 2008 | 4:38 |
| [`08-fixed-column-list.sql`](08-fixed-column-list.sql) | a new value is silently left out of a PIVOT's fixed column list | 2005 | 5:07 |
| [`09-cleanup.sql`](09-cleanup.sql) | drop the two temp tables | 2005 | 5:07 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:45 Receipts and a grid · 1:15 The demo: two temp tables · 1:46 PIVOT: quarters become columns · 2:17 The PIVOT trap · 2:50 Conditional aggregation: SUM(CASE) · 3:31 More than one aggregate · 4:08 UNPIVOT: back to rows · 4:38 Keeping the NULLs: CROSS APPLY VALUES · 5:07 The fixed column list · 5:42 Advanced: performance and versions · 6:19 Common mistakes · 6:46 Recap

## License

MIT. See [LICENSE](LICENSE).
