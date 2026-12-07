/* 02-the-trap-half-saved.sql
   Shows:    the trap: with XACT_ABORT OFF an error stops one statement, and COMMIT keeps half an order.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:54

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- By default (XACT_ABORT OFF), a constraint error stops only the
-- statement. The batch carries on, and COMMIT keeps the half-done work.
SET XACT_ABORT OFF;
BEGIN TRANSACTION;
    INSERT INTO Bakery.Orders (OrderID, OrderDate) VALUES (2001, '20240601');
    INSERT INTO Bakery.OrderLines (OrderID, ProductID, Qty) VALUES (2001, 1, 0);  -- Msg 547: CHECK
COMMIT TRANSACTION;
GO
-- Expected 1 row: order 2001 with 0 lines. Half an order was saved.
SELECT o.OrderID, COUNT(l.OrderID) AS Lines
FROM Bakery.Orders AS o
LEFT JOIN Bakery.OrderLines AS l ON l.OrderID = o.OrderID
WHERE o.OrderID = 2001
GROUP BY o.OrderID;
GO
