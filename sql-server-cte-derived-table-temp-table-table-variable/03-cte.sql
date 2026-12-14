/* 03-cte.sql
   Shows:    a CTE: the same query with a name, and proof that using it twice runs it twice.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:15

   Run the scripts in order, in one query window, in a test database.
   Everything is in the HoldDemo schema.
   Expected results are in the comments. */

WITH Totals AS
(
    SELECT CustomerID, SUM(Amount) AS Total
    FROM HoldDemo.Orders
    GROUP BY CustomerID
)
SELECT COUNT(*) AS BigCustomers
FROM Totals
WHERE Total > 5000;
-- Expected: 180, with the same plan as the derived table.
GO

-- ... but a CTE isn't stored: use it twice, and it runs twice ------
SET STATISTICS IO ON;
WITH Totals AS
(
    SELECT CustomerID, SUM(Amount) AS Total
    FROM HoldDemo.Orders
    GROUP BY CustomerID
)
SELECT COUNT(*) AS AboveAverage
FROM Totals
WHERE Total > (SELECT AVG(Total) FROM Totals);
SET STATISTICS IO OFF;
-- Expected: 500. In Messages, Orders shows Scan count 2: the table is
-- read once for each mention of the CTE.
GO
