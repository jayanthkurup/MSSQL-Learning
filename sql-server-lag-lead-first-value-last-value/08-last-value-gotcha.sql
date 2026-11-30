/* 08-last-value-gotcha.sql
   Shows:    gotcha: LAST_VALUE's default frame, and the ROWS BETWEEN fix.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    5:53

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- With ORDER BY and no frame, the frame is RANGE BETWEEN UNBOUNDED
-- PRECEDING AND CURRENT ROW: it ends at the current row (and any rows
-- tied with it on SalesMonth; there are none here).
-- Expected LastDefault: 1200, 1500, 1350, 1800, 1800, 2100 (the row itself)
-- Expected LastFixed:   2100 on every row
SELECT SalesMonth, Amount,
       LAST_VALUE(Amount) OVER (ORDER BY SalesMonth) AS LastDefault,
       LAST_VALUE(Amount) OVER (ORDER BY SalesMonth
                                ROWS BETWEEN UNBOUNDED PRECEDING
                                         AND UNBOUNDED FOLLOWING) AS LastFixed
FROM #MonthlySales
ORDER BY SalesMonth;
-- FIRST_VALUE doesn't have this problem: its frame already starts at the
-- first row. Or skip the frame and use LAST_VALUE's mirror image:
-- FIRST_VALUE(Amount) OVER (ORDER BY SalesMonth DESC) also gives 2100.
GO
