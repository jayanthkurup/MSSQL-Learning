/* 08-compare-two-tables.sql
   Shows:    every difference between two tables, labelled.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:45

   Run the scripts in order, in a test database.
   Everything is in the SetDemo schema.
   Expected results are in the comments. */

SELECT 'only in old' AS Found, d.ProductID, d.Name, d.Price
FROM (SELECT ProductID, Name, Price FROM SetDemo.PricesOld
      EXCEPT
      SELECT ProductID, Name, Price FROM SetDemo.PricesNew) AS d
UNION ALL
SELECT 'only in new', d.ProductID, d.Name, d.Price
FROM (SELECT ProductID, Name, Price FROM SetDemo.PricesNew
      EXCEPT
      SELECT ProductID, Name, Price FROM SetDemo.PricesOld) AS d
ORDER BY ProductID, Found DESC;
-- Expected: 4 rows. No rows at all: the tables hold the same rows.
--   only in old   2   Toaster   25.00
--   only in new   2   Toaster   27.00
--   only in old   4   Teapot    22.00
--   only in new   6   Jug       12.00
GO
