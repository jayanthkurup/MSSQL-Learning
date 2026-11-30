/* 04-lag-offset-default-lead.sql
   Shows:    LAG's offset and default, LEAD, and percent change.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    3:33

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected PrevOrZero: 0, 1200, 1500, 1350, 1800, 1800
-- Expected NextAmount: 1500, 1350, 1800, 1800, 2100, NULL
-- Expected PctChange:  NULL, 25.0, -10.0, 33.3, 0.0, 16.7
SELECT SalesMonth, Amount,
       LAG(Amount, 1, 0) OVER (ORDER BY SalesMonth) AS PrevOrZero,
       LEAD(Amount)      OVER (ORDER BY SalesMonth) AS NextAmount,
       CAST(100.0 * (Amount - LAG(Amount) OVER (ORDER BY SalesMonth))
            / LAG(Amount) OVER (ORDER BY SalesMonth) AS decimal(5,1)) AS PctChange
FROM #MonthlySales
ORDER BY SalesMonth;
-- LAG(Amount, 12) would reach back 12 rows: the same month last year.
