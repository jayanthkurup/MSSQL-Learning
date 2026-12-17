/* 10-cleanup.sql
   Shows:    drop the StringDemo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    5:50

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS StringDemo.Purchases, StringDemo.Customers;
DROP SCHEMA IF EXISTS StringDemo;
GO
