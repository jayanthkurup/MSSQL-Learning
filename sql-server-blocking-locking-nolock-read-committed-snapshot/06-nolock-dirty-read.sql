/* 06-nolock-dirty-read.sql
   Shows:    gotcha: NOLOCK reads an uncommitted change that is then rolled back.
   Requires: SQL Server 2005+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    4:20

   Needs TWO query windows, A and B. Run the steps in order, one at a
   time, in the window each comment names. Use a test server.
   Expected results are in the comments. */

-- WINDOW A: check the book out again, and don't finish.
BEGIN TRANSACTION;
UPDATE dbo.Books SET Status = 'Checked out' WHERE BookID = 1;

-- WINDOW B: a "fast" read with NOLOCK
SELECT Title, Status
FROM dbo.Books WITH (NOLOCK)
WHERE BookID = 1;
-- Returns at once: SQL Basics, 'Checked out'. That's a dirty read:
-- A hasn't committed. NOLOCK (= READ UNCOMMITTED) can also read rows
-- twice or miss them while pages move under an allocation-order scan.

-- WINDOW A: change of mind
ROLLBACK TRANSACTION;
-- The checkout never happened, but window B already reported it.
