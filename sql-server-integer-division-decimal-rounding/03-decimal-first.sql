/* 03-decimal-first.sql
   Shows:    make one side a decimal before dividing.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:41

   Run the scripts in order, in a test database.
   Everything is in the SumDemo schema.
   Expected results are in the comments. */

SELECT 3 / 8                          AS IntDivide,
       3 * 1.0 / 8                    AS TimesOne,
       CAST(3 AS decimal(10, 2)) / 8  AS CastFirst,
       CAST(3 / 8 AS decimal(10, 2))  AS CastTooLate;
-- Expected: 0, 0.375000, 0.375000, 0.00.
GO
