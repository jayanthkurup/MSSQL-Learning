/* 02-integer-division.sql
   Shows:    integer divided by integer gives an integer.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:22

   Run the scripts in order, in a test database.
   Everything is in the SumDemo schema.
   Expected results are in the comments. */

SELECT RegionName, Returns, Orders, Returns / Orders AS ReturnRate
FROM SumDemo.Region
WHERE RegionName = 'North';
-- Expected: North 3 8 0.
GO
