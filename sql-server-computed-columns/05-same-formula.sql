/* 05-same-formula.sql
   Shows:    Quantity * Price against Price * Quantity.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:32

   Run the scripts in order, in a test database.
   Everything is in the ComputedDemo schema.
   Expected results are in the comments. */

ALTER TABLE ComputedDemo.Orders ADD Total AS (Quantity * Price);
GO
CREATE INDEX IX_Total ON ComputedDemo.Orders (Total);
GO
SELECT OrderID, Total FROM ComputedDemo.Orders
WHERE Quantity * Price > 4990 OPTION (MAXDOP 1);
SELECT OrderID, Total FROM ComputedDemo.Orders
WHERE Price * Quantity > 4990 OPTION (MAXDOP 1);
-- Expected: 400 rows each time. About 5 logical reads for the first query, about 3,718 for the second.
GO
