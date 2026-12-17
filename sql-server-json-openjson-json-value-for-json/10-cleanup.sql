/* 10-cleanup.sql
   Shows:    drop the JsonDemo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:09

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS JsonDemo.OrderLines, JsonDemo.Messages;
DROP SCHEMA IF EXISTS JsonDemo;
GO
