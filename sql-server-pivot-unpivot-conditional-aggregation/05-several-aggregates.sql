/* 05-several-aggregates.sql
   Shows:    COUNT(CASE ...) and SUM(CASE ...) side by side.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    3:31

   Uses the temp tables from 01-setup-sales-and-targets.sql, which
   belong to one session: run 01 first, in the SAME query window.
   Msg 208 "Invalid object name '#Sales'" means this window is a
   new session (File > Open makes one): run 01 here first.
   Expected results are in the comments. */

SELECT Region,
       COUNT(CASE WHEN Qtr = 'Q1' THEN 1 END)           AS Q1Orders,
       SUM(CASE WHEN Qtr = 'Q1' THEN Amount ELSE 0 END) AS Q1Amount,
       COUNT(*)                                         AS Orders,
       SUM(Amount)                                      AS Total
FROM #Sales
GROUP BY Region
ORDER BY Region;
-- Expected (3 rows):
--   North   1   100   4   500
--   South   2   100   4   300
--   West    0     0   2   110
-- The Messages tab also shows "Warning: Null value is eliminated by an
-- aggregate or other SET operation." That's expected: the CASE returns
-- NULL for the rows that don't match, and COUNT skips them.
GO
