/* 04-big-customer-first.sql
   Shows:    sp_recompile this procedure only, then the scan reused for 1 row.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:23

   Run the scripts in order, in a test database, with the actual
   execution plan on (Ctrl+M). Everything is in the SniffDemo schema.
   Expected results are in the comments. */

EXEC sys.sp_recompile N'SniffDemo.GetOrders';  -- this procedure only
GO
SET STATISTICS IO ON;
EXEC SniffDemo.GetOrders @CustomerID = 1;      -- plan built for 99,000 rows
EXEC SniffDemo.GetOrders @CustomerID = 2;      -- reuses the scan
SET STATISTICS IO OFF;
-- Expected: both calls show a Clustered Index Scan of all 100,000 rows:
-- right for customer 1, wasteful for a customer with one order.
GO
