/* 04-identity-insert-and-reseed.sql
   Shows:    a number by hand, then move the counter.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    3:07

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

SET IDENTITY_INSERT NumberDemo.Orders ON;
INSERT INTO NumberDemo.Orders (OrderID, Customer) VALUES (2, 'Ben');
SET IDENTITY_INSERT NumberDemo.Orders OFF;

DBCC CHECKIDENT ('NumberDemo.Orders', RESEED, 1000);
INSERT INTO NumberDemo.Orders (Customer) VALUES ('Dev');

SELECT * FROM NumberDemo.Orders;
-- Expected: orders 1, 2, 3 and 1001.
GO
