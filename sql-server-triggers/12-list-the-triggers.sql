/* 12-list-the-triggers.sql
   Shows:    sys.triggers for the table and the database.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    9:30

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

SELECT name, parent_class_desc, is_instead_of_trigger, is_disabled
FROM sys.triggers
WHERE parent_id = OBJECT_ID('TriggerDemo.Products') OR parent_class = 0
ORDER BY name;
-- Expected: three table triggers and one database trigger.
GO
