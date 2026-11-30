/* 02-old-way-self-join.sql
   Shows:    the pre-2012 way: join the table to itself to get the previous month.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:07

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- (A correlated subquery or OUTER APPLY also worked; LAG needs none of them.)
-- Expected PrevAmount: NULL, 1200, 1500, 1350, 1800, 1800
SELECT cur.SalesMonth, cur.Amount, prev.Amount AS PrevAmount
FROM #MonthlySales AS cur
LEFT JOIN #MonthlySales AS prev
       ON prev.SalesMonth = DATEADD(month, -1, cur.SalesMonth)
ORDER BY cur.SalesMonth;
