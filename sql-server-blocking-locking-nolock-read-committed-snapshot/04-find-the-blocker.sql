/* 04-find-the-blocker.sql
   Shows:    find the blocker with sys.dm_exec_requests and blocking_session_id.
   Requires: SQL Server 2005+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    3:17

   Needs TWO query windows, A and B. Run the steps in order, one at a
   time, in the window each comment names. Use a test server.
   Expected results are in the comments. */

-- (Any window except B works; A is free, because its transaction is idle.)
-- Seeing other sessions' requests needs the VIEW SERVER STATE permission;
-- without it, sys.dm_exec_requests shows only your own session.
SELECT r.session_id,
       r.blocking_session_id,
       r.wait_type,
       r.wait_time AS wait_ms,
       t.text AS running_sql
FROM sys.dm_exec_requests AS r
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) AS t
WHERE r.blocking_session_id <> 0;
-- Expected 1 row: session_id = B (57), blocking_session_id = A (53),
-- wait_type LCK_M_S (waiting for a shared lock), wait_ms still growing,
-- running_sql = B's SELECT. The session IDs on your server will differ.
