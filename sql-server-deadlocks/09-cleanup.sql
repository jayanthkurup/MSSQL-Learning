/* 09-cleanup.sql
   Shows:    drops the demo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:15

   Run the scripts in order, in a test database.
   Everything is in the DeadDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS DeadDemo.Accounts, DeadDemo.Stock;
DROP SCHEMA IF EXISTS DeadDemo;
GO
