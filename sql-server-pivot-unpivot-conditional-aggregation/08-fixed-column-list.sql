/* 08-fixed-column-list.sql
   Shows:    a new value is silently left out of a PIVOT's fixed column list.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    5:07

   Uses the temp tables from 01-setup-sales-and-targets.sql, which
   belong to one session: run 01 first, in the SAME query window.
   Msg 208 "Invalid object name '#Sales'" means this window is a
   new session (File > Open makes one): run 01 here first.
   Expected results are in the comments. */

INSERT INTO #Sales (Region, Qtr, Amount) VALUES ('East', 'Q1', 60);

SELECT Qtr, [North], [South], [West]
FROM (SELECT Region, Qtr, Amount FROM #Sales) AS s
PIVOT (SUM(Amount) FOR Region IN ([North], [South], [West])) AS p
ORDER BY Qtr;
-- Expected (4 rows): East's 60 is not there, and there is no error:
--   Q1   100   100  NULL
--   Q2   150    90    70
--   Q3   120  NULL    40
--   Q4   130   110  NULL
-- To pick up new values, build the list from the data with dynamic
-- SQL (episode 17). Run 01 again to remove East.
GO
