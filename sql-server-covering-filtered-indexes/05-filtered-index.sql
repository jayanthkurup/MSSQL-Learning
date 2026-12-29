/* 05-filtered-index.sql
   Shows:    an index that holds only the open orders.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:24

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

SELECT OrderID, OrderDate, Amount
FROM CoverDemo.Orders
WHERE Status = 'Open' ORDER BY OrderDate OPTION (MAXDOP 1);
GO
CREATE INDEX IX_Open ON CoverDemo.Orders (OrderDate)
INCLUDE (Amount) WHERE Status = 'Open';
GO
SELECT OrderID, OrderDate, Amount
FROM CoverDemo.Orders
WHERE Status = 'Open' ORDER BY OrderDate OPTION (MAXDOP 1);
-- Expected: 1,000 rows. About 5,906 logical reads without the index, and 6 with it.
GO
