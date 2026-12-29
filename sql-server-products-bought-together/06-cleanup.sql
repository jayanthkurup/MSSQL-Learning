/* 06-cleanup.sql
   Shows:    drops the demo table and schema.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    3:52

   Run the scripts in order, in a test database.
   Everything is in the BasketDemo schema.
   Expected results are in the comments. */

DROP TABLE IF EXISTS BasketDemo.OrderItems;
DROP SCHEMA IF EXISTS BasketDemo;
GO
