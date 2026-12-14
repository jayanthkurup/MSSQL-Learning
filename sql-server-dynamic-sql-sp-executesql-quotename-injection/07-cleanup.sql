/* 07-cleanup.sql
   Shows:    drop the DynSqlDemo tables and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    5:29

   Run each script as one batch, in a test database. Everything is in
   the DynSqlDemo schema, and nothing outside it is ever changed.
   Expected results are in the comments. */

DROP TABLE IF EXISTS DynSqlDemo.Customers;
DROP TABLE IF EXISTS DynSqlDemo.Staff;
DROP TABLE IF EXISTS DynSqlDemo.Sales;
DROP SCHEMA IF EXISTS DynSqlDemo;
GO
