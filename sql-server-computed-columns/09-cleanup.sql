/* 09-cleanup.sql
   Shows:    drops the demo procedure, table and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:41

   Run the scripts in order, in a test database.
   Everything is in the ComputedDemo schema.
   Expected results are in the comments. */

SET STATISTICS IO OFF;
DROP PROCEDURE IF EXISTS ComputedDemo.OldFix;
DROP TABLE IF EXISTS ComputedDemo.Orders;
DROP SCHEMA IF EXISTS ComputedDemo;
GO
