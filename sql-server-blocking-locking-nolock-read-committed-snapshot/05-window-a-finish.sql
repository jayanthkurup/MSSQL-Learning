/* 05-window-a-finish.sql
   Shows:    WINDOW A: ROLLBACK (or COMMIT) releases the lock; KILL as a last resort.
   Requires: SQL Server 2005+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    3:51

   Needs TWO query windows, A and B. Run the steps in order, one at a
   time, in the window each comment names. Use a test server.
   Expected results are in the comments. */

ROLLBACK TRANSACTION;   -- or COMMIT TRANSACTION
-- Window B's SELECT finishes at once. After ROLLBACK it shows 'On shelf'.
-- If you can't reach the blocking session, KILL 53 (A's ID) from another
-- window ends it, and SQL Server rolls back its open transaction.
