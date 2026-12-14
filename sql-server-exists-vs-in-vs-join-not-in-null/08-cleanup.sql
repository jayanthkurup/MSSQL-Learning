/* 08-cleanup.sql
   Shows:    drop the MatchDemo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:33

   Run the scripts in order, in a test database.
   Everything is in the MatchDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS MatchDemo.Orders;
DROP TABLE IF EXISTS MatchDemo.Customers;
DROP SCHEMA IF EXISTS MatchDemo;
GO
