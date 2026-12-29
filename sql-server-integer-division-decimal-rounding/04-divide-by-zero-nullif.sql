/* 04-divide-by-zero-nullif.sql
   Shows:    divide by zero, and NULLIF.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    2:13

   Run the scripts in order, in a test database.
   Everything is in the SumDemo schema.
   Expected results are in the comments. */

SELECT RegionName, Returns * 1.0 / Orders AS ReturnRate
FROM SumDemo.Region;
GO
SELECT RegionName, Returns * 1.0 / NULLIF(Orders, 0) AS ReturnRate
FROM SumDemo.Region
ORDER BY RegionName;
-- Expected: First query: Msg 8134, Divide by zero error encountered. With NULLIF: East NULL; North 0.375000000000; South 0.000000000000.
GO
