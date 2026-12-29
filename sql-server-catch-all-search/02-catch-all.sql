/* 02-catch-all.sql
   Shows:    one plan for two very different searches.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    1:45

   Run the scripts in order, in a test database.
   Everything is in the SearchDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE SearchDemo.FindOrders
    @CustomerID int = NULL, @OrderDate date = NULL, @City varchar(20) = NULL
AS
SELECT OrderID, CustomerID, OrderDate, City
FROM SearchDemo.Orders
WHERE (@CustomerID IS NULL OR CustomerID = @CustomerID)
  AND (@OrderDate  IS NULL OR OrderDate  = @OrderDate)
  AND (@City       IS NULL OR City       = @City);
GO
EXEC SearchDemo.FindOrders @CustomerID = 42;
EXEC SearchDemo.FindOrders @City = 'Bern';
-- Expected: 40 rows with 482 logical reads, then 2,000 rows with 612,851. The first call decides the plan.
GO
