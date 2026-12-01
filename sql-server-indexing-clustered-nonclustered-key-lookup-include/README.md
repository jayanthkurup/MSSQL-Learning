# sql-server-indexing-clustered-nonclustered-key-lookup-include

Companion scripts for a video on **SQL Server indexing**: clustered vs nonclustered
indexes, key lookups, and covering indexes with `INCLUDE`, told through one analogy: an index
is a book. One query (a customer's orders by date) goes from a full scan to a seek with key
lookups to a covering seek. One script per step.

Watch the video: https://youtu.be/3amt5CK-e84

## Requirements

`INCLUDE` columns, `DROP_EXISTING` and `ROW_NUMBER` need SQL Server 2005 or later. The setup
script uses the `date` type, which needs SQL Server 2008, so run the set on SQL Server 2008 or
later, or Azure SQL (Azure SQL Database or Azure SQL Managed Instance). The demo builds a
100,000-row temp table, so nothing is left behind.

In SSMS, turn on **Include Actual Execution Plan** (Ctrl+M) to see each plan, and read the
logical reads in the **Messages** tab (`01` turns on `SET STATISTICS IO`).

## How to run

1. Open a query window in **SSMS** or **VS Code with the MSSQL extension**, connected to any database.
2. Run `01-setup-orders.sql`.
3. In **the same query window**, run the other scripts in order. `#Orders` is a session temp
   table, so a new tab or connection won't see it. Run `01` again there if you need it.
4. Each script's comments describe the plan shape to expect, so you can compare it with yours.

## Contents

| Script | What it shows | Min. version | Video |
|--------|---------------|--------------|-------|
| [`01-setup-orders.sql`](01-setup-orders.sql) | the demo table #Orders: 100,000 orders, 1,000 customers; turns on STATISTICS IO | 2008 | 1:19 |
| [`02-scan-without-index.sql`](02-scan-without-index.sql) | one customer's orders with only the clustered index: a Clustered Index Scan | 2005 | 2:20 |
| [`03-nonclustered-key-lookup.sql`](03-nonclustered-key-lookup.sql) | a nonclustered index: Index Seek plus a Key Lookup per row | 2005 | 2:49 |
| [`04-covering-index-include.sql`](04-covering-index-include.sql) | INCLUDE makes it covering: Index Seek only, no lookups, no sort | 2005 | 3:20 |

Video chapters: 0:00 Intro · 0:10 Overview · 0:44 An index is a book · 1:19 The demo table (#Orders) · 1:49 How SQL Server stores a table · 2:20 No index: Clustered Index Scan · 2:49 Nonclustered index: Seek + Key Lookup · 3:20 Covering index with INCLUDE · 3:45 Three numbers side by side · 4:08 Advanced: key order, Sort, tipping point · 5:01 Advanced: the cost of indexes · 5:38 Advanced: versions · 6:03 Common mistakes · 6:43 Recap

## License

MIT. See [LICENSE](LICENSE).
