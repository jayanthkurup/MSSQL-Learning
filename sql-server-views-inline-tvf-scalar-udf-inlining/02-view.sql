/* 02-view.sql
   Shows:    CREATE OR ALTER VIEW, then query it like a table.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    1:53

   Run the scripts in order, in a test database. Everything is in
   the Shop schema; 01 rebuilds it, so you can start again any time.
   Expected results are in the comments. */

CREATE OR ALTER VIEW Shop.LineTotals
AS
SELECT LineID, OrderID, ProductID, Qty, UnitPrice,
       Qty * UnitPrice AS LineTotal
FROM Shop.OrderLines;
GO

SELECT OrderID, SUM(LineTotal) AS OrderTotal
FROM Shop.LineTotals
GROUP BY OrderID
ORDER BY OrderID;
-- Expected (4 rows):
--   1001   170.00
--   1002    47.50
--   1003   180.00
--   1004   360.00
GO
