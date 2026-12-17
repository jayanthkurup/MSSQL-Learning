/* 03-string-agg-null-values.sql
   Shows:    STRING_AGG skips NULL values, and how to show them.
   Requires: SQL Server 2017+, or Azure SQL Database / Managed Instance
   Video:    2:42

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

SELECT c.FirstName,
       COUNT(*) AS PurchaseRows,
       STRING_AGG(p.Product, ', ')                      AS Skipped,
       STRING_AGG(ISNULL(p.Product, '(unknown)'), ', ') AS Shown
FROM StringDemo.Customers AS c
JOIN StringDemo.Purchases AS p ON p.CustomerID = c.CustomerID
WHERE c.CustomerID = 2
GROUP BY c.CustomerID, c.FirstName;
-- Expected: 2 rows counted, but Skipped holds only Phone.
GO
