/* 06-unpivot.sql
   Shows:    UNPIVOT: columns back to rows, and the NULL that disappears.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    4:08

   Uses the temp tables from 01-setup-sales-and-targets.sql, which
   belong to one session: run 01 first, in the SAME query window.
   Msg 208 "Invalid object name '#Sales'" means this window is a
   new session (File > Open makes one): run 01 here first.
   Expected results are in the comments. */

SELECT Region, Qtr, Target
FROM #Targets
UNPIVOT (Target FOR Qtr IN (Q1, Q2, Q3, Q4)) AS u
ORDER BY Region, Qtr;
-- Expected: 11 rows, not 12. West's Q1 target is NULL, so UNPIVOT
-- drops it: West starts at Q2 80.
GO
