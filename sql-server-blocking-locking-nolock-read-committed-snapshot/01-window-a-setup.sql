/* 01-window-a-setup.sql
   Shows:    WINDOW A: create the LockDemo database and the Books table.
   Requires: SQL Server 2008+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    1:22

   Needs TWO query windows, A and B. Run the steps in order, one at a
   time, in the window each comment names. Use a test server.
   Expected results are in the comments. */

-- Stop if a database called LockDemo already exists: step 8 drops it.
IF DB_ID('LockDemo') IS NOT NULL
BEGIN
    RAISERROR('LockDemo already exists. Rename the demo database, or drop it yourself first. Then run SET NOEXEC OFF.', 16, 1);
    SET NOEXEC ON;   -- compiles but runs nothing more in this window, so the next steps can't touch it
END;
CREATE DATABASE LockDemo;
GO
USE LockDemo;
GO
CREATE TABLE dbo.Books
(
    BookID int         NOT NULL PRIMARY KEY,
    Title  varchar(40) NOT NULL,
    Status varchar(20) NOT NULL
);

INSERT INTO dbo.Books (BookID, Title, Status)
VALUES (1, 'SQL Basics',   'On shelf'),
       (2, 'Query Tuning', 'On shelf'),
       (3, 'Indexing',     'On shelf');

SELECT @@SPID AS MySession;   -- note window A's session ID (say 53)
GO
