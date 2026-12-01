/* 08-denormalized-reporting-table.sql
   Shows:    when to stop: a rebuildable DailySales reporting table.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    7:21

   Run the scripts in order, in one database (a test database). They
   create real tables in a schema called Bakery; episode 11 builds on them.
   Expected results are in the comments. */

-- Reports read daily totals all day long. Store them pre-joined and
-- pre-summed, and rebuild them from the normalized tables (nightly, say).
-- The normalized tables stay the source of truth.
IF OBJECT_ID('Bakery.DailySales') IS NOT NULL DROP TABLE Bakery.DailySales;

SELECT o.OrderDate AS SaleDate,
       COUNT(DISTINCT o.OrderID)  AS Orders,
       SUM(l.Qty * p.UnitPrice)   AS Revenue
INTO Bakery.DailySales
FROM Bakery.Orders     AS o
JOIN Bakery.OrderLines AS l ON l.OrderID   = o.OrderID
JOIN Bakery.Products   AS p ON p.ProductID = l.ProductID
GROUP BY o.OrderDate;

-- Expected 2 rows: 2024-05-01 2 orders 10.50 | 2024-05-02 1 order 17.00
SELECT SaleDate, Orders, Revenue
FROM Bakery.DailySales
ORDER BY SaleDate;
GO
