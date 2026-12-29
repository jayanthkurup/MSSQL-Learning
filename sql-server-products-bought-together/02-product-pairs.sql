/* 02-product-pairs.sql
   Shows:    join each order to itself, first product < second.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    1:18

   Run the scripts in order, in a test database.
   Everything is in the BasketDemo schema.
   Expected results are in the comments. */

WITH Items AS
(
    SELECT DISTINCT OrderID, Product FROM BasketDemo.OrderItems
)
SELECT a.Product AS ProductA, b.Product AS ProductB, COUNT(*) AS Orders
FROM Items AS a
JOIN Items AS b ON b.OrderID = a.OrderID AND a.Product < b.Product
GROUP BY a.Product, b.Product
ORDER BY Orders DESC, ProductA, ProductB;
-- Expected: Ink-Pens 4; Ink-Paper 2; Ink-Tape 2; Paper-Pens 2; Paper-Tape 1; Pens-Tape 1.
GO
