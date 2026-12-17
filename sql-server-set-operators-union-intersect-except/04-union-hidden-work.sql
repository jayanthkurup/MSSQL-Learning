/* 04-union-hidden-work.sql
   Shows:    UNION ALL and UNION on one column: compare the two plans.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:45

   Run the scripts in order, in a test database.
   Everything is in the SetDemo schema.
   Expected results are in the comments. */

SELECT Name FROM SetDemo.PricesOld
UNION ALL
SELECT Name FROM SetDemo.PricesNew;
-- Expected: 10 names. Plan: a Concatenation, nothing else.

SELECT Name FROM SetDemo.PricesOld
UNION
SELECT Name FROM SetDemo.PricesNew;
-- Expected: 6 names. Plan: the same Concatenation, then a Sort (Distinct
-- Sort) to find the duplicates. (In 03 the primary key was in the
-- list, so SQL Server could merge two ordered scans and skip the sort.)
GO
