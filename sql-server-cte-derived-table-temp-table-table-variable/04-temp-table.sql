/* 04-temp-table.sql
   Shows:    a temp table: stored once in tempdb, with statistics.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:16

   Run the scripts in order, in one query window, in a test database.
   Everything is in the HoldDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS #Totals;
SET STATISTICS IO ON;
SELECT CustomerID, SUM(Amount) AS Total
INTO #Totals
FROM HoldDemo.Orders
GROUP BY CustomerID;

SELECT COUNT(*) AS AboveAverage
FROM #Totals
WHERE Total > (SELECT AVG(Total) FROM #Totals);
SET STATISTICS IO OFF;
-- Expected: 500. Orders is read once, to fill #Totals; after that only
-- the small temp table is read, however often you use it.
GO
