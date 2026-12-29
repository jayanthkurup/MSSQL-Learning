/* 08-cleanup.sql
   Shows:    drops the demo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    7:01

   Run the scripts in order, in a test database.
   Everything is in the BatchDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS BatchDemo.Messages, BatchDemo.Senders, BatchDemo.Logs;
DROP SCHEMA IF EXISTS BatchDemo;
GO
