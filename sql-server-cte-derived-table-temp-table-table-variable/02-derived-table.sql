/* 02-derived-table.sql
   Shows:    a derived table: a subquery in FROM, used once.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:47

   Run the scripts in order, in one query window, in a test database.
   Everything is in the HoldDemo schema.
   Expected results are in the comments. */

SELECT COUNT(*) AS BigCustomers
FROM (SELECT CustomerID, SUM(Amount) AS Total
      FROM HoldDemo.Orders
      GROUP BY CustomerID) AS Totals
WHERE Total > 5000;
-- Expected: 180
GO
