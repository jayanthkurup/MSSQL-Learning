/* 03-offset-page-5000.sql
   Shows:    the same query, page 5,000.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    2:26

   Run the scripts in order, in a test database.
   Everything is in the PageDemo schema.
   Expected results are in the comments. */

DECLARE @page int = 5000, @size int = 10;
SELECT OrderID, OrderDate, Customer, Amount
FROM PageDemo.Orders
ORDER BY OrderDate DESC, OrderID DESC
OFFSET (@page - 1) * @size ROWS
FETCH NEXT @size ROWS ONLY;
-- Expected: 10 rows, starting at order 50010. Logical reads: about 219.
GO
