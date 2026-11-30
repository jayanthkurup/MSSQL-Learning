/* 03-lag-month-over-month.sql
   Shows:    LAG: the previous month's amount and the change.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    2:58

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected PrevAmount: NULL, 1200, 1500, 1350, 1800, 1800
-- Expected Change:     NULL, 300, -150, 450, 0, 300
SELECT SalesMonth, Amount,
       LAG(Amount) OVER (ORDER BY SalesMonth)          AS PrevAmount,
       Amount - LAG(Amount) OVER (ORDER BY SalesMonth) AS Change
FROM #MonthlySales
ORDER BY SalesMonth;
