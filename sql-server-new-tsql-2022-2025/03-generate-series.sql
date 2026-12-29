/* 03-generate-series.sql
   Shows:    every day of the week, also the days without sales.
   Requires: SQL Server 2022+, or Azure SQL Database / Managed Instance
   Video:    2:19

   Run the scripts in order, in a test database.
   Everything is in the NewDemo schema.
   Expected results are in the comments. */

SELECT DATEADD(day, d.value, '2026-12-01') AS SaleDay, ISNULL(s.Amount, 0) AS Amount
FROM GENERATE_SERIES(0, 6) AS d
LEFT JOIN NewDemo.Sales AS s ON s.SaleDate = DATEADD(day, d.value, '2026-12-01')
ORDER BY SaleDay;
-- Expected: seven days, and 0 on the days without sales (3, 4 and 6 December).
GO
