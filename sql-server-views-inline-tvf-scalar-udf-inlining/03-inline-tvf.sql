/* 03-inline-tvf.sql
   Shows:    an inline table-valued function: a view with parameters.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    2:22

   Run the scripts in order, in a test database. Everything is in
   the Shop schema; 01 rebuilds it, so you can start again any time.
   Expected results are in the comments. */

CREATE OR ALTER FUNCTION Shop.LinesForOrder (@OrderID int)
RETURNS TABLE
AS
RETURN
    SELECT LineID, ProductID, LineTotal
    FROM Shop.LineTotals
    WHERE OrderID = @OrderID;
GO

SELECT LineID, ProductID, LineTotal
FROM Shop.LinesForOrder(1003)
ORDER BY LineID;
-- Expected (2 rows):
--   4   1   100.00
--   5   4    80.00
GO
