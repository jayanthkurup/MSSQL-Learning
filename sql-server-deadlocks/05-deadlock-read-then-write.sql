/* 05-deadlock-read-then-write.sql
   Shows:    two windows: one of them fails on purpose with error 1205.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:39

   Run the scripts in order, in a test database.
   Everything is in the DeadDemo schema.
   Expected results are in the comments. */

-- Window A first, then the same code in window B
BEGIN TRANSACTION;
DECLARE @quantity int =
    (SELECT Quantity FROM DeadDemo.Stock WITH (HOLDLOCK) WHERE ProductID = 1);
WAITFOR DELAY '00:00:08';
UPDATE DeadDemo.Stock SET Quantity = @quantity - 1 WHERE ProductID = 1;
COMMIT TRANSACTION;
-- Expected: Msg 1205 in one of the two windows.
GO
