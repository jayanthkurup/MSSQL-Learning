/* 03-column-by-column.sql
   Shows:    the column-by-column way misses the NULL value change.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    2:05

   Run the scripts in order, in a test database.
   Everything is in the HashDemo schema.
   Expected results are in the comments. */

SELECT s.CustomerID, s.Name
FROM HashDemo.StageCustomer AS s
JOIN HashDemo.Customer AS c ON c.CustomerID = s.CustomerID
WHERE c.Name <> s.Name OR c.City <> s.City OR c.Phone <> s.Phone;
-- Expected: only 2 Ben (Cal's NULL phone is missed).
GO
