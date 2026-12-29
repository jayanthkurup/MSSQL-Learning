/* 11-drop-server-triggers.sql
   Shows:    drop both server triggers, and check that none is left.
   Requires: SQL Server 2016+, or Azure SQL Managed Instance (not Azure SQL Database),
             and the CONTROL SERVER permission
   Video:    8:50

   Run it on a test server of your own: a server trigger affects
   every database and every login on that server.
   Expected results are in the comments. */

DROP TRIGGER IF EXISTS trg_TriggerDemo_Logon ON ALL SERVER;
DROP TRIGGER IF EXISTS trg_TriggerDemo_Databases ON ALL SERVER;

SELECT COUNT(*) AS ServerTriggersLeft FROM sys.server_triggers
WHERE name IN (N'trg_TriggerDemo_Logon', N'trg_TriggerDemo_Databases');
-- Expected: 0.
GO
