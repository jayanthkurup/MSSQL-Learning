/* 04-on-delete-cascade.sql
   Shows:    ON DELETE CASCADE: deleting an order deletes its lines.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:59

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- Expected: 1 order and its 1 line deleted; 4 order lines remain
DELETE FROM Bakery.Orders WHERE OrderID = 1002;

SELECT COUNT(*) AS LinesLeft FROM Bakery.OrderLines;   -- 4
-- Other actions: ON DELETE SET NULL, SET DEFAULT, NO ACTION (the default),
-- and the same four for ON UPDATE.
GO
