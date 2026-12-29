/* 09-snapshot-isolation.sql
   Shows:    the SNAPSHOT isolation level that the video names: allowed on the database,
             chosen by each session. A transaction keeps one view of the data, from its
             first read to its COMMIT.
   Requires: SQL Server 2005+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    5:52

   Run it after 07 and before 08-cleanup. Needs TWO query windows, A and B, both in
   LockDemo. Run the steps in order, one at a time, in the window each comment names.
   Expected results are in the comments. */

-- WINDOW A: allow SNAPSHOT on the database. Unlike READ_COMMITTED_SNAPSHOT,
-- this doesn't need the other connections to leave.
ALTER DATABASE LockDemo SET ALLOW_SNAPSHOT_ISOLATION ON;
SELECT name, snapshot_isolation_state_desc, is_read_committed_snapshot_on
FROM sys.databases
WHERE name = 'LockDemo';
-- Expected: LockDemo | ON | 1 (READ_COMMITTED_SNAPSHOT is still on from 07)

-- WINDOW A: choose SNAPSHOT for this session, and read book 2.
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
BEGIN TRANSACTION;
SELECT Title, Status FROM dbo.Books WHERE BookID = 2;
-- Expected: Query Tuning | On shelf

-- WINDOW B: change book 2. It doesn't wait, and it commits.
UPDATE dbo.Books SET Status = 'Checked out' WHERE BookID = 2;

-- WINDOW A: the same SELECT, still inside the transaction.
SELECT Title, Status FROM dbo.Books WHERE BookID = 2;
-- Expected: Query Tuning | On shelf. The transaction still sees the data as it was
-- at its first read. (With READ_COMMITTED_SNAPSHOT alone, each statement sees the
-- last committed version, so this one would already say Checked out.)
COMMIT TRANSACTION;
SELECT Title, Status FROM dbo.Books WHERE BookID = 2;
-- Expected: Query Tuning | Checked out
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;   -- window A back to the default
