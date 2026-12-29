/* 05-fix-own-path.sql
   Shows:    a small query for the most common search; needs script 03.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    4:02

   Run the scripts in order, in a test database.
   Everything is in the SearchDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE SearchDemo.FindOrdersBranch
    @CustomerID int = NULL, @OrderDate date = NULL, @City varchar(20) = NULL
AS
IF @CustomerID IS NOT NULL AND @OrderDate IS NULL AND @City IS NULL
    SELECT OrderID, CustomerID, OrderDate, City
    FROM SearchDemo.Orders WHERE CustomerID = @CustomerID;
ELSE
    EXEC SearchDemo.FindOrdersRecompile @CustomerID, @OrderDate, @City;
GO
EXEC SearchDemo.FindOrdersBranch @CustomerID = 42;
-- Expected: 40 rows, 133 logical reads.
GO
