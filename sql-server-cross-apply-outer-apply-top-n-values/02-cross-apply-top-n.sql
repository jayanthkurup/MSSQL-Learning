/* 02-cross-apply-top-n.sql
   Shows:    CROSS APPLY: the top 2 orders for every customer.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:55

   Run the scripts in order, in a test database.
   Everything is in the ApplyDemo schema.
   Expected results are in the comments. */

SELECT c.Name, t.OrderID, t.Amount
FROM ApplyDemo.Customers AS c
CROSS APPLY (SELECT TOP (2) o.OrderID, o.Quantity * o.UnitPrice AS Amount
             FROM ApplyDemo.Orders AS o
             WHERE o.CustomerID = c.CustomerID
             ORDER BY o.Quantity * o.UnitPrice DESC, o.OrderID) AS t
ORDER BY c.CustomerID, t.Amount DESC, t.OrderID;
-- Expected: 5 rows. Ann: order 4 (120.00), order 2 (90.00).
-- Bob: order 5 (100.00), order 6 (15.00). Chen: order 7 (70.00).
-- Dana is missing: CROSS APPLY drops a row when the inner query is empty.
GO
