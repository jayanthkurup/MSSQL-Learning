/* 02-string-agg.sql
   Shows:    many rows become one list, in the order you set.
   Requires: SQL Server 2017+, or Azure SQL Database / Managed Instance
   Video:    2:08

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

SELECT c.FirstName,
       STRING_AGG(p.Product, ', ') WITHIN GROUP (ORDER BY p.Product) AS Products
FROM StringDemo.Customers AS c
JOIN StringDemo.Purchases AS p ON p.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName
ORDER BY c.CustomerID;
-- Expected: Bag, Laptop, Mouse / Phone / Case, Tablet
GO
