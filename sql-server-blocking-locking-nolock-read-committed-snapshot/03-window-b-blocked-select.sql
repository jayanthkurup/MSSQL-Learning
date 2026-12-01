/* 03-window-b-blocked-select.sql
   Shows:    WINDOW B: a SELECT that waits for window A.
   Requires: SQL Server 2005+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    2:53

   Needs TWO query windows, A and B. Run the steps in order, one at a
   time, in the window each comment names. Use a test server.
   Expected results are in the comments. */

USE LockDemo;
SELECT @@SPID AS MySession;   -- note window B's session ID (say 57)

SELECT Title, Status
FROM dbo.Books
WHERE BookID = 1;
-- Under the default READ COMMITTED (locking), this waits: it needs a
-- shared (S) lock, which conflicts with A's exclusive lock.
-- The query just keeps running: "Executing query..."
