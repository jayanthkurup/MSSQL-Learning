/* 03-computed-column.sql
   Shows:    the expression gets a name.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    2:21

   Run the scripts in order, in a test database.
   Everything is in the ComputedDemo schema.
   Expected results are in the comments. */

ALTER TABLE ComputedDemo.Orders
ADD Domain AS SUBSTRING(Email, CHARINDEX('@', Email) + 1, 60);
GO
SELECT TOP (3) OrderID, Email, Domain
FROM ComputedDemo.Orders WHERE OrderID >= 99 ORDER BY OrderID;
-- Expected: orders 99, 100 and 101 with their email address and domain.
GO
