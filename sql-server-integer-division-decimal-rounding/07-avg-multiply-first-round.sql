/* 07-avg-multiply-first-round.sql
   Shows:    AVG of an int, multiply first, and ROUND's third argument.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    4:09

   Run the scripts in order, in a test database.
   Everything is in the SumDemo schema.
   Expected results are in the comments. */

SELECT AVG(Orders)       AS AvgInt,
       AVG(Orders * 1.0) AS AvgDecimal
FROM SumDemo.Region
WHERE Orders > 0;
SELECT CAST(1 AS money) / 3 * 3 AS DivideFirst,
       CAST(1 AS money) * 3 / 3 AS MultiplyFirst,
       ROUND(2.79, 1)           AS Rounded,
       ROUND(2.79, 1, 1)        AS Truncated;
-- Expected: AvgInt 7; AvgDecimal 7.500000. Then DivideFirst 0.9999; MultiplyFirst 1.00; Rounded 2.80; Truncated 2.70.
GO
