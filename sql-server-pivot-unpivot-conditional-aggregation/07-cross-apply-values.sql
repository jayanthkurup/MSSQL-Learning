/* 07-cross-apply-values.sql
   Shows:    CROSS APPLY (VALUES ...): unpivot and keep the NULLs.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:38

   Uses the temp tables from 01-setup-sales-and-targets.sql, which
   belong to one session: run 01 first, in the SAME query window.
   Msg 208 "Invalid object name '#Sales'" means this window is a
   new session (File > Open makes one): run 01 here first.
   Expected results are in the comments. */

SELECT t.Region, v.Qtr, v.Target
FROM #Targets AS t
CROSS APPLY (VALUES ('Q1', t.Q1), ('Q2', t.Q2),
                    ('Q3', t.Q3), ('Q4', t.Q4)) AS v (Qtr, Target)
ORDER BY t.Region, v.Qtr;
-- Expected: all 12 rows, including West  Q1  NULL.
GO
