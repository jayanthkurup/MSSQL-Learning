/* 08-try-to-drop-a-table.sql
   Shows:    fails on purpose: error 50002, and both tables stay.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    5:37

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

DROP TABLE TriggerDemo.PriceLog;
-- Expected: error 50002, and the drop is undone.
GO
SELECT name FROM sys.tables WHERE schema_id = SCHEMA_ID('TriggerDemo');
-- Expected: both tables are still there.
GO
