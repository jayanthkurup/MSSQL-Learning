/* 02-pivot.sql
   Shows:    PIVOT on a derived table: quarters become columns, gaps are NULL.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    1:46

   Uses the temp tables from 01-setup-sales-and-targets.sql, which
   belong to one session: run 01 first, in the SAME query window.
   Msg 208 "Invalid object name '#Sales'" means this window is a
   new session (File > Open makes one): run 01 here first.
   Expected results are in the comments. */

SELECT Region, [Q1], [Q2], [Q3], [Q4]
FROM (SELECT Region, Qtr, Amount FROM #Sales) AS s
PIVOT (SUM(Amount) FOR Qtr IN ([Q1], [Q2], [Q3], [Q4])) AS p
ORDER BY Region;
-- Expected (3 rows):
--   North   100   150   120   130
--   South   100    90  NULL   110   (Q1 = 80 + 20)
--   West   NULL    70    40  NULL   (no sales: NULL, not 0)
GO
