/* 02-everything-at-once.sql
   Shows:    two windows: one lock on the whole table, then a rollback.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:41

   Run the scripts in order, in a test database.
   Everything is in the BatchDemo schema.
   Expected results are in the comments. */

-- While it waits, change one new row in a second window:
-- UPDATE BatchDemo.Logs SET Note = 'new text' WHERE LogID = 499999;
BEGIN TRANSACTION;
DELETE FROM BatchDemo.Logs WHERE LoggedAt < '2024-07-19';

SELECT resource_type AS Locked, request_mode AS Mode, COUNT(*) AS Locks
FROM sys.dm_tran_locks
WHERE request_session_id = @@SPID AND
      (resource_type IN ('PAGE', 'KEY') OR resource_associated_entity_id = OBJECT_ID('BatchDemo.Logs'))
GROUP BY resource_type, request_mode;

SELECT database_transaction_log_bytes_used / 1048576 AS LogMB
FROM sys.dm_tran_database_transactions
WHERE transaction_id = CURRENT_TRANSACTION_ID() AND database_id = DB_ID();
WAITFOR DELAY '00:00:08';
ROLLBACK TRANSACTION;
-- Expected: one X lock on the whole table, and about 30 MB of log. The second window waits.
GO
