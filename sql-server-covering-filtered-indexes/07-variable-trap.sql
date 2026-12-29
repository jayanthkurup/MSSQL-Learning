/* 07-variable-trap.sql
   Shows:    a variable hides the value from the plan; needs script 05.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:26

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

DECLARE @Status varchar(10) = 'Open';
SELECT OrderID, OrderDate, Amount
FROM CoverDemo.Orders
WHERE Status = @Status ORDER BY OrderDate OPTION (MAXDOP 1);
SELECT OrderID, OrderDate, Amount
FROM CoverDemo.Orders
WHERE Status = @Status ORDER BY OrderDate OPTION (MAXDOP 1, RECOMPILE);
-- Expected: about 5,906 logical reads with the variable, and 6 with RECOMPILE.
GO
