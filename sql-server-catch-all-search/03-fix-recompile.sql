/* 03-fix-recompile.sql
   Shows:    one line at the end.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    2:28

   Run the scripts in order, in a test database.
   Everything is in the SearchDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE SearchDemo.FindOrdersRecompile
    @CustomerID int = NULL, @OrderDate date = NULL, @City varchar(20) = NULL
AS
SELECT OrderID, CustomerID, OrderDate, City
FROM SearchDemo.Orders
WHERE (@CustomerID IS NULL OR CustomerID = @CustomerID)
  AND (@OrderDate  IS NULL OR OrderDate  = @OrderDate)
  AND (@City       IS NULL OR City       = @City)
OPTION (RECOMPILE);
GO
EXEC SearchDemo.FindOrdersRecompile @CustomerID = 42;
EXEC SearchDemo.FindOrdersRecompile @City = 'Bern';
-- Expected: the same rows. Logical reads: 133, then 3,239.
GO
