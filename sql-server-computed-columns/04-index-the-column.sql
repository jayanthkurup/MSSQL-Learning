/* 04-index-the-column.sql
   Shows:    an index on it, and the old query again; needs script 03.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    2:52

   Run the scripts in order, in a test database.
   Everything is in the ComputedDemo schema.
   Expected results are in the comments. */

CREATE INDEX IX_Domain ON ComputedDemo.Orders (Domain) INCLUDE (Email);
GO
SELECT OrderID, Email
FROM ComputedDemo.Orders
WHERE SUBSTRING(Email, CHARINDEX('@', Email) + 1, 60) = 'contoso.com'
OPTION (MAXDOP 1);
-- Expected: the same 2,000 rows, about 15 logical reads: an index seek.
GO
