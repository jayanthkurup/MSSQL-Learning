/* 06-fix-updlock.sql
   Shows:    two windows: window B waits when it reads.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:10

   Run the scripts in order, in a test database.
   Everything is in the DeadDemo schema.
   Expected results are in the comments. */

-- Window A first, then the same code in window B
BEGIN TRANSACTION;
DECLARE @quantity int =
    (SELECT Quantity FROM DeadDemo.Stock WITH (UPDLOCK) WHERE ProductID = 1);
WAITFOR DELAY '00:00:08';
UPDATE DeadDemo.Stock SET Quantity = @quantity - 1 WHERE ProductID = 1;
COMMIT TRANSACTION;
SELECT Name, Quantity FROM DeadDemo.Stock;
-- Expected: B waits for A, and no laptop is lost.
GO
