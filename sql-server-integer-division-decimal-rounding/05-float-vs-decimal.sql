/* 05-float-vs-decimal.sql
   Shows:    float is approximate, decimal is exact.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    2:41

   Run the scripts in order, in a test database.
   Everything is in the SumDemo schema.
   Expected results are in the comments. */

SELECT CASE WHEN CAST(0.1 AS float) + CAST(0.2 AS float) = 0.3
            THEN 'equal' ELSE 'not equal' END AS FloatSum,
       CASE WHEN CAST(0.1 AS decimal(5, 2)) + 0.2 = 0.3
            THEN 'equal' ELSE 'not equal' END AS DecimalSum;
-- Expected: FloatSum not equal; DecimalSum equal.
GO
