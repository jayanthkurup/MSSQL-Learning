/* 03-small-customer-first.sql
   Shows:    the plan built for 1 row, reused for 99,000 (watch STATISTICS IO).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:26

   Run the scripts in order, in a test database, with the actual
   execution plan on (Ctrl+M). Everything is in the SniffDemo schema.
   Expected results are in the comments. */

SET STATISTICS IO ON;
EXEC SniffDemo.GetOrders @CustomerID = 2;      -- 1 row
EXEC SniffDemo.GetOrders @CustomerID = 1;      -- 99,000 rows, SAME plan
SET STATISTICS IO OFF;
-- Expected: 1 row, then 99,000 rows. Both calls show the same plan:
-- Index Seek on IX_Orders_CustomerID + Key Lookup, estimated 1 row.
-- For customer 1 that's 99,000 key lookups, and far more logical reads
-- than reading the whole table once.
GO
