/* 05-unpivot-with-values.sql
   Shows:    CROSS APPLY (VALUES ...): columns into rows, keeping the NULL.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:32

   Run the scripts in order, in a test database.
   Everything is in the ApplyDemo schema.
   Expected results are in the comments. */

SELECT s.Region, v.Qtr, v.Amount
FROM ApplyDemo.QuarterlySales AS s
CROSS APPLY (VALUES ('Q1', s.Q1), ('Q2', s.Q2), ('Q3', s.Q3), ('Q4', s.Q4)) AS v (Qtr, Amount)
ORDER BY s.Region, v.Qtr;
-- Expected: 8 rows, four per region. South's Q3 is kept, with a NULL
-- amount (UNPIVOT would drop that row).
GO
