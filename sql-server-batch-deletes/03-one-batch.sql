/* 03-one-batch.sql
   Shows:    two windows: 4,000 rows, and nobody waits.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    2:22

   Run the scripts in order, in a test database.
   Everything is in the BatchDemo schema.
   Expected results are in the comments. */

-- And run the same UPDATE in the second window again.
BEGIN TRANSACTION;
DELETE TOP (4000) FROM BatchDemo.Logs WHERE LoggedAt < '2024-07-19';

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
-- Expected: 8,000 KEY locks, only IX on the table, and about 1 MB of log. The second window does not wait.
GO
