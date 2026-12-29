/* 08-deadlock-priority-low.sql
   Shows:    a nightly job offers itself as the deadlock victim.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    5:45

   Run the scripts in order, in a test database.
   Everything is in the DeadDemo schema.
   Expected results are in the comments. */

SET DEADLOCK_PRIORITY LOW;                -- at the start of the job
SELECT deadlock_priority
FROM sys.dm_exec_sessions
WHERE session_id = @@SPID;
SET DEADLOCK_PRIORITY NORMAL;             -- at the end of the job
-- Expected: -5 (LOW), and the session is back at NORMAL (0) afterwards.
GO
