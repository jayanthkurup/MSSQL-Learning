/* 07-joins-put-it-back.sql
   Shows:    joins rebuild the sheet, with order totals.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    6:48

   Run the scripts in order, in one database (a test database). They
   create real tables in a schema called Bakery; episode 11 builds on them.
   Expected results are in the comments. */

-- Expected 3 rows: 1001 Asha Rao 8.00 | 1002 Ben Ng 2.50 | 1003 Asha Rao 17.00
SELECT o.OrderID, o.OrderDate, c.Name AS Customer,
       SUM(l.Qty * p.UnitPrice) AS OrderTotal
FROM Bakery.Orders     AS o
JOIN Bakery.Customers  AS c ON c.CustomerID = o.CustomerID
JOIN Bakery.OrderLines AS l ON l.OrderID    = o.OrderID
JOIN Bakery.Products   AS p ON p.ProductID  = l.ProductID
GROUP BY o.OrderID, o.OrderDate, c.Name
ORDER BY o.OrderID;
