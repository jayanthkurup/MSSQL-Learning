/* 05-intersect.sql
   Shows:    INTERSECT: the rows in both, with NULLs treated as the same value.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:35

   Run the scripts in order, in a test database.
   Everything is in the SetDemo schema.
   Expected results are in the comments. */

SELECT ProductID, Name, Price FROM SetDemo.PricesOld
INTERSECT
SELECT ProductID, Name, Price FROM SetDemo.PricesNew
ORDER BY ProductID;
-- Expected: 3 rows: 1 Kettle 30.00, 3 Mug 8.00, 5 Cup NULL.
-- Cup is there: set operators treat two NULLs as the same value.
GO
