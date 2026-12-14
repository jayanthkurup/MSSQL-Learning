/* 04-update-output.sql
   Shows:    UPDATE ... OUTPUT deleted and inserted: old and new values.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    3:15

   Run the scripts in order, in a test database: each Expected comment
   assumes the scripts before it ran once. 01 rebuilds the Stock schema.
   Expected results are in the comments. */

UPDATE Stock.Products
SET Price = Price * 1.10
OUTPUT inserted.ProductID, deleted.Price AS OldPrice, inserted.Price AS NewPrice
WHERE Sku IN ('SKU-001', 'SKU-002');
-- Expected (2 rows):
--   1   30.00   33.00
--   2   25.00   27.50
GO
