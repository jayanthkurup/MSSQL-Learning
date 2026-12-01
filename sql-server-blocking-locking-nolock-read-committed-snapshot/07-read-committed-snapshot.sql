/* 07-read-committed-snapshot.sql
   Shows:    the fix for readers: READ_COMMITTED_SNAPSHOT returns the last committed version.
   Requires: SQL Server 2005+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    4:57

   Needs TWO query windows, A and B. Run the steps in order, one at a
   time, in the window each comment names. Use a test server.
   Expected results are in the comments. */

-- WINDOW A: readers get the last committed version instead of waiting.
-- Changing it needs no other active connections in the database:
-- WITH ROLLBACK IMMEDIATE rolls back other sessions' open transactions
-- and disconnects them: window B will be disconnected. Reconnect it, then
-- run USE LockDemo again.
USE master;
ALTER DATABASE LockDemo SET READ_COMMITTED_SNAPSHOT ON WITH ROLLBACK IMMEDIATE;
USE LockDemo;

-- WINDOW A: check the book out again, and don't finish.
BEGIN TRANSACTION;
UPDATE dbo.Books SET Status = 'Checked out' WHERE BookID = 1;

-- WINDOW B: the same plain SELECT as step 3
USE LockDemo;
SELECT Title, Status
FROM dbo.Books
WHERE BookID = 1;
-- Returns at once: SQL Basics, 'On shelf' (the last committed version,
-- from the version store in tempdb). No dirty read, no waiting.
-- Writers still block writers: an UPDATE of book 1 from B would wait.

-- WINDOW A
ROLLBACK TRANSACTION;
