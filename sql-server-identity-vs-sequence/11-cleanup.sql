/* 11-cleanup.sql
   Shows:    drop the NumberDemo objects and schema.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    7:13

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS NumberDemo.Orders, NumberDemo.OrderLog;
DROP TABLE IF EXISTS NumberDemo.Invoices, NumberDemo.CreditNotes, NumberDemo.Bills, NumberDemo.BillCounter;
DROP SEQUENCE IF EXISTS NumberDemo.DocumentNo;
DROP SCHEMA IF EXISTS NumberDemo;
GO
