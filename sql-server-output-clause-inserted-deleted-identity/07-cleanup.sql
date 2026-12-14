/* 07-cleanup.sql
   Shows:    drop the Stock schema's tables and the schema.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    4:16

   Run the scripts in order, in a test database: each Expected comment
   assumes the scripts before it ran once. 01 rebuilds the Stock schema.
   Expected results are in the comments. */

IF OBJECT_ID('Stock.PriceAudit') IS NOT NULL DROP TABLE Stock.PriceAudit;
IF OBJECT_ID('Stock.Products')   IS NOT NULL DROP TABLE Stock.Products;
IF SCHEMA_ID('Stock') IS NOT NULL EXEC('DROP SCHEMA Stock');
GO
