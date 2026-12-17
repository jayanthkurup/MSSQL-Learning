/* 06-nullif-divide-by-zero.sql
   Shows:    a divide-by-zero error, then NULLIF to avoid it.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:22

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

SELECT Name, 100 / Discount AS Ratio
FROM NullDemo.Customers
ORDER BY CustomerID;
-- Expected: an error. Msg 8134, Divide by zero error encountered
-- (Chen's discount is 0).
GO

SELECT Name, Discount, 100 / NULLIF(Discount, 0) AS Ratio
FROM NullDemo.Customers
ORDER BY CustomerID;
-- Expected: 5 rows, no error. Ratio is 10 for Ann and 20 for Eve, and
-- NULL for Bob, Chen and Dana.
GO
