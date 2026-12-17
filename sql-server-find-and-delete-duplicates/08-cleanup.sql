/* 08-cleanup.sql
   Shows:    drop the DupDemo table and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:25

   Run the scripts in order, in a test database.
   Everything is in the DupDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS DupDemo.Contacts;
DROP SCHEMA IF EXISTS DupDemo;
GO
