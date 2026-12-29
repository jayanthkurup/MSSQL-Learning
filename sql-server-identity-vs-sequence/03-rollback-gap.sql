/* 03-rollback-gap.sql
   Shows:    a rollback uses up a number.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    2:31

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

BEGIN TRANSACTION;
INSERT INTO NumberDemo.Orders (Customer) VALUES ('Ben');
ROLLBACK TRANSACTION;

INSERT INTO NumberDemo.Orders (Customer) VALUES ('Cara');

SELECT * FROM NumberDemo.Orders;
-- Expected: orders 1 and 3. Number 2 is lost.
GO
