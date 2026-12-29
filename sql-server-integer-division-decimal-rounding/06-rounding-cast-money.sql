/* 06-rounding-cast-money.sql
   Shows:    ROUND, CAST to int, and money.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    3:05

   Run the scripts in order, in a test database.
   Everything is in the SumDemo schema.
   Expected results are in the comments. */

SELECT ROUND(2.5, 0)           AS Round25,
       ROUND(-2.5, 0)          AS RoundMinus25,
       CAST(2.7 AS int)        AS CastToInt,
       CAST(1 AS money) / 3 * 3 AS MoneyThirds;
-- Expected: 3.0, -3.0, 2, 0.9999.
GO
