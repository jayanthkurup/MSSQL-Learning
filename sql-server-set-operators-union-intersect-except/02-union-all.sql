/* 02-union-all.sql
   Shows:    UNION ALL: stack two results and keep every row.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:01

   Run the scripts in order, in a test database.
   Everything is in the SetDemo schema.
   Expected results are in the comments. */

SELECT ProductID, Name, Price FROM SetDemo.PricesOld
UNION ALL
SELECT ProductID, Name, Price FROM SetDemo.PricesNew
ORDER BY ProductID, Price;
-- Expected: 10 rows. Kettle, Mug and Cup appear twice.
GO
