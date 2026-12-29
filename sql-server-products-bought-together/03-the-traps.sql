/* 03-the-traps.sql
   Shows:    <> counts each pair twice, and repeats count again.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    1:52

   Run the scripts in order, in a test database.
   Everything is in the BasketDemo schema.
   Expected results are in the comments. */

SELECT a.Product AS ProductA, b.Product AS ProductB, COUNT(*) AS Orders
FROM BasketDemo.OrderItems AS a
JOIN BasketDemo.OrderItems AS b ON b.OrderID = a.OrderID AND a.Product <> b.Product
GROUP BY a.Product, b.Product
HAVING a.Product IN ('Ink', 'Pens') AND b.Product IN ('Ink', 'Pens')
ORDER BY ProductA;
-- Expected: Ink-Pens 5 and Pens-Ink 5 (doubled, and order 6 counted twice).
GO
