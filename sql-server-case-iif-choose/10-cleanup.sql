/* 10-cleanup.sql
   Shows:    drop the CaseDemo table and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    7:00

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS CaseDemo.Orders;
DROP SCHEMA IF EXISTS CaseDemo;
GO
