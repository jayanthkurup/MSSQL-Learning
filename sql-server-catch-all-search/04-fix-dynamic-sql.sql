/* 04-fix-dynamic-sql.sql
   Shows:    only the conditions that are needed, with real parameters.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    3:13

   Run the scripts in order, in a test database.
   Everything is in the SearchDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER PROCEDURE SearchDemo.FindOrdersDynamic
    @CustomerID int = NULL, @OrderDate date = NULL, @City varchar(20) = NULL
AS
DECLARE @sql nvarchar(max) = N'SELECT OrderID, CustomerID, OrderDate, City
FROM SearchDemo.Orders WHERE 1 = 1';
IF @CustomerID IS NOT NULL SET @sql += N' AND CustomerID = @CustomerID';
IF @OrderDate  IS NOT NULL SET @sql += N' AND OrderDate = @OrderDate';
IF @City       IS NOT NULL SET @sql += N' AND City = @City';
EXEC sys.sp_executesql @sql,
     N'@CustomerID int, @OrderDate date, @City varchar(20)',
     @CustomerID, @OrderDate, @City;
GO
EXEC SearchDemo.FindOrdersDynamic @CustomerID = 42;
EXEC SearchDemo.FindOrdersDynamic @City = 'Bern';
-- Expected: the same rows. Logical reads: 133, then 3,239.
GO
