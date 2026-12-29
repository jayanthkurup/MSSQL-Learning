/* 03-covering-index.sql
   Shows:    the same index with INCLUDE.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    2:24

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

CREATE INDEX IX_Customer ON CoverDemo.Orders (CustomerID)
INCLUDE (OrderDate, Amount) WITH (DROP_EXISTING = ON);
GO
SELECT OrderDate, Amount
FROM CoverDemo.Orders
WHERE CustomerID = 42;
-- Expected: the same rows, 7 logical reads: an index seek and no lookups.
GO
