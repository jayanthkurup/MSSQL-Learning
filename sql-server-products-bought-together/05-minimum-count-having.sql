/* 05-minimum-count-having.sql
   Shows:    on a large table: keep the pairs with a minimum count.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    3:30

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
HAVING COUNT(*) >= 2
ORDER BY Orders DESC, ProductA, ProductB;
-- Expected: Ink-Pens 4; Ink-Paper 2; Ink-Tape 2; Paper-Pens 2 (the two pairs seen once are gone).
GO
