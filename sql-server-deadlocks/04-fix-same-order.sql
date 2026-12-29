/* 04-fix-same-order.sql
   Shows:    two windows: window B waits, and nobody fails.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:07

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
-- Window B, while A is waiting: Ben pays Ann 20, and account 1 comes first
BEGIN TRANSACTION;
UPDATE DeadDemo.Accounts SET Balance += 20 WHERE AccountID = 1;
UPDATE DeadDemo.Accounts SET Balance -= 20 WHERE AccountID = 2;
COMMIT TRANSACTION;
SELECT * FROM DeadDemo.Accounts;
-- Expected: B waits, and then both payments are done.
GO
