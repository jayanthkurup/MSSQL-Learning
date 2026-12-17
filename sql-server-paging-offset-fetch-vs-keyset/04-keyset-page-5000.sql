/* 04-keyset-page-5000.sql
   Shows:    keyset paging, the same ten rows.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:01

   Run the scripts in order, in a test database.
   Everything is in the PageDemo schema.
   Expected results are in the comments. */

DECLARE @lastDate date = '2024-05-15', @lastID int = 50011, @size int = 10;
SELECT TOP (@size) OrderID, OrderDate, Customer, Amount
FROM PageDemo.Orders
WHERE OrderDate < @lastDate
   OR (OrderDate = @lastDate AND OrderID < @lastID)
ORDER BY OrderDate DESC, OrderID DESC;
-- Expected: the same 10 rows. Logical reads: 2.
GO
SET STATISTICS IO OFF;
GO
