/* 02-deadlock-different-order.sql
   Shows:    two windows: one of them fails on purpose with error 1205.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:39

   Run the scripts in order, in a test database.
   Everything is in the DeadDemo schema.
   Expected results are in the comments. */

-- Window A, first: Ann pays Ben 10
BEGIN TRANSACTION;
UPDATE DeadDemo.Accounts SET Balance -= 10 WHERE AccountID = 1;
WAITFOR DELAY '00:00:08';
UPDATE DeadDemo.Accounts SET Balance += 10 WHERE AccountID = 2;
COMMIT TRANSACTION;
GO
-- Window B, while A is waiting: Ben pays Ann 20
BEGIN TRANSACTION;
UPDATE DeadDemo.Accounts SET Balance -= 20 WHERE AccountID = 2;
UPDATE DeadDemo.Accounts SET Balance += 20 WHERE AccountID = 1;
COMMIT TRANSACTION;
-- Expected: Msg 1205 in one of the two windows.
GO
