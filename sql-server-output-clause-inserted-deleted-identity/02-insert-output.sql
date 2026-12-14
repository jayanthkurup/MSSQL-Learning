/* 02-insert-output.sql
   Shows:    INSERT ... OUTPUT inserted: the new rows with their identity values.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    1:58

   Run the scripts in order, in a test database: each Expected comment
   assumes the scripts before it ran once. 01 rebuilds the Stock schema.
   Expected results are in the comments. */

INSERT INTO Stock.Products (Sku, Name, Price)
OUTPUT inserted.ProductID, inserted.Sku, inserted.Name
VALUES ('SKU-004', 'Teapot', 22.00), ('SKU-005', 'Cup', 6.00);
-- Expected (2 rows):
--   4   SKU-004   Teapot
--   5   SKU-005   Cup
-- OUTPUT returns rows in no guaranteed order: output a key you know (Sku)
-- with each new ID, and sort afterwards if order matters.
GO
