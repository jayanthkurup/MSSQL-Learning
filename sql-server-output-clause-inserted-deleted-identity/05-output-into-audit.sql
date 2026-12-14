/* 05-output-into-audit.sql
   Shows:    OUTPUT INTO an audit table: the change and its record in one statement.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    3:43

   Run the scripts in order, in a test database: each Expected comment
   assumes the scripts before it ran once. 01 rebuilds the Stock schema.
   Expected results are in the comments. */

UPDATE Stock.Products
SET Price = Price - 1.00
OUTPUT inserted.ProductID, deleted.Price, inserted.Price
INTO Stock.PriceAudit (ProductID, OldPrice, NewPrice)
WHERE Price < 10.00;

SELECT ProductID, OldPrice, NewPrice
FROM Stock.PriceAudit
ORDER BY ProductID;
-- Expected (4 rows):
--   3   8.00   7.00
--   5   6.00   5.00
--   6   9.00   8.00
--   7   7.50   6.50
GO
