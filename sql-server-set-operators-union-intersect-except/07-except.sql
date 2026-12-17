/* 07-except.sql
   Shows:    EXCEPT in both directions: the order matters.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:21

   Run the scripts in order, in a test database.
   Everything is in the SetDemo schema.
   Expected results are in the comments. */

SELECT ProductID, Name, Price FROM SetDemo.PricesOld
EXCEPT
SELECT ProductID, Name, Price FROM SetDemo.PricesNew
ORDER BY ProductID;
-- Expected: 2 rows: 2 Toaster 25.00, 4 Teapot 22.00

SELECT ProductID, Name, Price FROM SetDemo.PricesNew
EXCEPT
SELECT ProductID, Name, Price FROM SetDemo.PricesOld
ORDER BY ProductID;
-- Expected: 2 rows: 2 Toaster 27.00, 6 Jug 12.00. The order matters.
GO
