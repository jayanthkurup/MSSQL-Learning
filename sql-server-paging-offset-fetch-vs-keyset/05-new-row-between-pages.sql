/* 05-new-row-between-pages.sql
   Shows:    a new order makes one row appear twice.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    3:33

   Run the scripts in order, in a test database.
   Everything is in the PageDemo schema.
   Expected results are in the comments. */

SELECT OrderID, OrderDate FROM PageDemo.Orders
ORDER BY OrderDate DESC, OrderID DESC
OFFSET 0 ROWS FETCH NEXT 3 ROWS ONLY;

INSERT INTO PageDemo.Orders VALUES (100001, '2025-09-26', 'New customer', 25);

SELECT OrderID, OrderDate FROM PageDemo.Orders
ORDER BY OrderDate DESC, OrderID DESC
OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY;
-- Expected: page 2 starts with 99998, which page 1 already showed.
GO
