/* 10-fk-index-and-indexed-view.sql
   Shows:    two things the video names: an index on the foreign key column ProductID in
             OrderLines, and an indexed view, which SQL Server keeps up to date on every
             change, instead of the reporting table in 08.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    8:21 (the index) and 9:12 (the indexed view)

   Run it after 08. It puts everything back at the end, so 09 and episode 11 work as
   before. Expected results are in the comments. */

-- 1. SQL Server indexes a primary key, but not a foreign key. OrderLines' key starts
-- with OrderID, so the joins and deletes on ProductID need their own index.
CREATE INDEX IX_OrderLines_ProductID ON Bakery.OrderLines (ProductID);
GO

-- 2. An indexed view: the daily totals of 08, stored and kept up to date by SQL Server.
-- It needs SCHEMABINDING and COUNT_BIG(*), and it can't use COUNT(DISTINCT), so it
-- counts order lines instead of orders.
CREATE VIEW Bakery.DailySalesView
WITH SCHEMABINDING
AS
SELECT o.OrderDate AS SaleDate,
       COUNT_BIG(*)             AS OrderLines,
       SUM(l.Qty * p.UnitPrice) AS Revenue
FROM Bakery.Orders     AS o
JOIN Bakery.OrderLines AS l ON l.OrderID   = o.OrderID
JOIN Bakery.Products   AS p ON p.ProductID = l.ProductID
GROUP BY o.OrderDate;
GO
CREATE UNIQUE CLUSTERED INDEX CX_DailySalesView ON Bakery.DailySalesView (SaleDate);
GO

-- Expected 2 rows: 2024-05-01 3 lines 10.50 | 2024-05-02 2 lines 17.00
SELECT SaleDate, OrderLines, Revenue FROM Bakery.DailySalesView ORDER BY SaleDate;

-- A new line: one eclair for order 1002. No rebuild needed.
INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty) VALUES (1002, 3, 1);
SELECT SaleDate, OrderLines, Revenue FROM Bakery.DailySalesView ORDER BY SaleDate;
-- Expected: 2024-05-01 4 lines 14.50 | 2024-05-02 2 lines 17.00
GO

-- 3. Put everything back: the view first, because SCHEMABINDING stops changes to its tables.
DELETE FROM Bakery.OrderLines WHERE OrderID = 1002 AND ProductID = 3;
DROP VIEW Bakery.DailySalesView;
DROP INDEX IX_OrderLines_ProductID ON Bakery.OrderLines;
GO
