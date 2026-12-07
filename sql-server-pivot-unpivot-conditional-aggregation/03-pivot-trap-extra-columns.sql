/* 03-pivot-trap-extra-columns.sql
   Shows:    PIVOT straight on the table: every other column is grouped on.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    2:17

   Uses the temp tables from 01-setup-sales-and-targets.sql, which
   belong to one session: run 01 first, in the SAME query window.
   Msg 208 "Invalid object name '#Sales'" means this window is a
   new session (File > Open makes one): run 01 here first.
   Expected results are in the comments. */

SELECT *
FROM #Sales
PIVOT (SUM(Amount) FOR Qtr IN ([Q1], [Q2], [Q3], [Q4])) AS p
ORDER BY SaleID;
-- Expected: 10 rows, one per sale. SaleID is grouped on too, so each
-- row has one amount and three NULLs:
--   1  North   100  NULL  NULL  NULL
--   2  North  NULL   150  NULL  NULL   ... and so on
GO
