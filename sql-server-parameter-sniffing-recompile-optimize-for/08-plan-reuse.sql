/* 08-plan-reuse.sql
   Shows:    sys.dm_exec_procedure_stats: one cached plan, two executions.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    6:08

   Run the scripts in order, in a test database, with the actual
   execution plan on (Ctrl+M). Everything is in the SniffDemo schema.
   Expected results are in the comments. */

SELECT OBJECT_NAME(object_id) AS ProcedureName, execution_count
FROM sys.dm_exec_procedure_stats
WHERE database_id = DB_ID()
  AND object_id = OBJECT_ID('SniffDemo.GetOrders');
-- Expected: GetOrders   2  (the two calls in 04 share one plan)
GO
