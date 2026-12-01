/* 02-window-a-open-transaction.sql
   Shows:    WINDOW A: check a book out inside a transaction, and don't commit.
   Requires: SQL Server 2005+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    2:31

   Needs TWO query windows, A and B. Run the steps in order, one at a
   time, in the window each comment names. Use a test server.
   Expected results are in the comments. */

BEGIN TRANSACTION;

UPDATE dbo.Books
SET Status = 'Checked out'
WHERE BookID = 1;
-- No COMMIT yet: window A now holds an exclusive (X) lock on book 1.
