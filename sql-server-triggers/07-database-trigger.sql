/* 07-database-trigger.sql
   Shows:    a database DDL trigger that protects the TriggerDemo tables.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    5:37

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER TRIGGER trg_TriggerDemo_NoDrop
ON DATABASE FOR DROP_TABLE AS
BEGIN
    SET NOCOUNT ON;
    IF EVENTDATA().value('(/EVENT_INSTANCE/SchemaName)[1]', 'sysname') = N'TriggerDemo'
        THROW 50002, 'Tables in TriggerDemo are protected.', 1;
END;
GO
