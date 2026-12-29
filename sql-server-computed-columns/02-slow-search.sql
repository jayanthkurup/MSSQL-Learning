/* 02-slow-search.sql
   Shows:    a search that an index on Email cannot seek.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:46

   Run the scripts in order, in a test database.
   Everything is in the ComputedDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Email
FROM ComputedDemo.Orders
WHERE SUBSTRING(Email, CHARINDEX('@', Email) + 1, 60) = 'contoso.com'
OPTION (MAXDOP 1);
-- Expected: 2,000 rows, about 3,718 logical reads: a scan of the whole table.
GO
