/* 07-first-value.sql
   Shows:    FIRST_VALUE: growth since January.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    5:22

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected JanAmount: 1200 on every row
-- Expected SinceJan:  0, 300, 150, 600, 600, 900
SELECT SalesMonth, Amount,
       FIRST_VALUE(Amount) OVER (ORDER BY SalesMonth)          AS JanAmount,
       Amount - FIRST_VALUE(Amount) OVER (ORDER BY SalesMonth) AS SinceJan
FROM #MonthlySales
ORDER BY SalesMonth;
