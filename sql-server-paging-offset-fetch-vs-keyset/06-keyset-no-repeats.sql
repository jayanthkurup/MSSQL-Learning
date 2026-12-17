/* 06-keyset-no-repeats.sql
   Shows:    keyset paging at the same moment.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:59

   Run the scripts in order, in a test database.
   Everything is in the PageDemo schema.
   Expected results are in the comments. */

DECLARE @lastDate date = '2025-09-26', @lastID int = 99998;
SELECT TOP (3) OrderID, OrderDate
FROM PageDemo.Orders
WHERE OrderDate < @lastDate
   OR (OrderDate = @lastDate AND OrderID < @lastID)
ORDER BY OrderDate DESC, OrderID DESC;
-- Expected: 99997, 99996, 99995. Nothing repeats.
GO
