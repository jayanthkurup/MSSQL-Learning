/* 02-offset-first-page.sql
   Shows:    OFFSET FETCH, page 1.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    1:56

   Run the scripts in order, in a test database.
   Everything is in the PageDemo schema.
   Expected results are in the comments. */

DECLARE @page int = 1, @size int = 10;
SELECT OrderID, OrderDate, Customer, Amount
FROM PageDemo.Orders
ORDER BY OrderDate DESC, OrderID DESC
OFFSET (@page - 1) * @size ROWS
FETCH NEXT @size ROWS ONLY;
-- Expected: 10 rows, starting at order 100000. Logical reads: 2.
GO
