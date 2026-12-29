/* 10-cleanup.sql
   Shows:    drops the demo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:25

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

SET STATISTICS IO OFF;
DROP TABLE IF EXISTS CoverDemo.Orders, CoverDemo.Users;
DROP SCHEMA IF EXISTS CoverDemo;
GO
