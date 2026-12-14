/* 06-delete-output.sql
   Shows:    DELETE ... OUTPUT deleted: the rows you removed.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    4:16

   Run the scripts in order, in a test database: each Expected comment
   assumes the scripts before it ran once. 01 rebuilds the Stock schema.
   Expected results are in the comments. */

DELETE FROM Stock.Products
OUTPUT deleted.ProductID, deleted.Sku, deleted.Name, deleted.Price
WHERE Price < 7.00;
-- Expected (2 rows):
--   5   SKU-005   Cup    5.00
--   7   SKU-007   Bowl   6.50
GO
