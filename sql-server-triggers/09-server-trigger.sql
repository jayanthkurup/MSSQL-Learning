/* 09-server-trigger.sql
   Shows:    a server trigger that reports new and dropped databases.
   Requires: SQL Server 2016 SP1+, or Azure SQL Managed Instance (not Azure SQL Database),
             and the CONTROL SERVER permission
   Video:    6:03

   Run it on a test server of your own: a server trigger affects
   every database and every login on that server.
   Expected results are in the comments. */

CREATE OR ALTER TRIGGER trg_TriggerDemo_Databases
ON ALL SERVER FOR CREATE_DATABASE, DROP_DATABASE AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @e xml = EVENTDATA(), @msg nvarchar(400);
    SET @msg = CONCAT(@e.value('(/EVENT_INSTANCE/EventType)[1]', 'sysname'), N' ',
                      @e.value('(/EVENT_INSTANCE/DatabaseName)[1]', 'sysname'), N' by ',
                      @e.value('(/EVENT_INSTANCE/LoginName)[1]', 'sysname'));
    PRINT @msg;
END;
GO
CREATE DATABASE TriggerDemoDB;
DROP DATABASE TriggerDemoDB;
-- Expected: one message for each event, with the login that did it.
GO
