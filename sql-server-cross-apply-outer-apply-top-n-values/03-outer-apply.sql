/* 03-outer-apply.sql
   Shows:    OUTER APPLY: the same, keeping the customer with no orders.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:23

   Run the scripts in order, in a test database.
   Everything is in the ApplyDemo schema.
   Expected results are in the comments. */

SELECT c.Name, t.OrderID, t.Amount
FROM ApplyDemo.Customers AS c
OUTER APPLY (SELECT TOP (2) o.OrderID, o.Quantity * o.UnitPrice AS Amount
             FROM ApplyDemo.Orders AS o
             WHERE o.CustomerID = c.CustomerID
             ORDER BY o.Quantity * o.UnitPrice DESC, o.OrderID) AS t
ORDER BY c.CustomerID, t.Amount DESC, t.OrderID;
-- Expected: 6 rows: the same five, plus Dana with NULL, NULL.
GO
