/* 02-the-join.sql
   Shows:    the join: only some orders find their customer.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:13

   Run the scripts in order, in a test database.
   Everything is in the HidDemo schema.
   Expected results are in the comments. */

SELECT o.OrderID, o.CustomerCode
FROM HidDemo.ImportOrder AS o
JOIN HidDemo.Customer AS c ON c.CustomerCode = o.CustomerCode
ORDER BY o.OrderID;
-- Expected: 1 C001; 2 'C002 ' (the trailing space is ignored by =).
GO
