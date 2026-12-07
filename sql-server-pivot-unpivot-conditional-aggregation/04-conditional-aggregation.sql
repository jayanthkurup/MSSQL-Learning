/* 04-conditional-aggregation.sql
   Shows:    SUM(CASE ...): the same report, with zeros and a total.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    2:50

   Uses the temp tables from 01-setup-sales-and-targets.sql, which
   belong to one session: run 01 first, in the SAME query window.
   Msg 208 "Invalid object name '#Sales'" means this window is a
   new session (File > Open makes one): run 01 here first.
   Expected results are in the comments. */

SELECT Region,
       SUM(CASE WHEN Qtr = 'Q1' THEN Amount ELSE 0 END) AS Q1,
       SUM(CASE WHEN Qtr = 'Q2' THEN Amount ELSE 0 END) AS Q2,
       SUM(CASE WHEN Qtr = 'Q3' THEN Amount ELSE 0 END) AS Q3,
       SUM(CASE WHEN Qtr = 'Q4' THEN Amount ELSE 0 END) AS Q4,
       SUM(Amount)                                      AS Total
FROM #Sales
GROUP BY Region
ORDER BY Region;
-- Expected (3 rows): the gaps are 0, and there's a total:
--   North   100   150   120   130   500
--   South   100    90     0   110   300
--   West      0    70    40     0   110
GO
