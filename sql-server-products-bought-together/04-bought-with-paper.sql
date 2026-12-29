/* 04-bought-with-paper.sql
   Shows:    what else is in the paper orders, and the share.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    2:22

   Run the scripts in order, in a test database.
   Everything is in the BasketDemo schema.
   Expected results are in the comments. */

WITH Items AS
(
    SELECT DISTINCT OrderID, Product FROM BasketDemo.OrderItems
)
SELECT b.Product AS AlsoBought, COUNT(*) AS Orders,
       CAST(100.0 * COUNT(*)
            / (SELECT COUNT(*) FROM Items WHERE Product = 'Paper')
            AS decimal(5,1)) AS PctOfPaperOrders
FROM Items AS a
JOIN Items AS b ON b.OrderID = a.OrderID AND b.Product <> a.Product
WHERE a.Product = 'Paper'
GROUP BY b.Product
ORDER BY Orders DESC, AlsoBought;
-- Expected: Ink 2 (66.7), Pens 2 (66.7), Tape 1 (33.3).
GO
