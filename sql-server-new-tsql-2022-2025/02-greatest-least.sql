/* 02-greatest-least.sql
   Shows:    the cheapest and the dearest price in one row.
   Requires: SQL Server 2022+, or Azure SQL Database / Managed Instance
   Video:    1:47

   Run the scripts in order, in a test database.
   Everything is in the NewDemo schema.
   Expected results are in the comments. */

SELECT Name, WebPrice, ShopPrice,
       LEAST(WebPrice, ShopPrice)    AS Cheapest,
       GREATEST(WebPrice, ShopPrice) AS Dearest
FROM NewDemo.Products;
-- Expected: four products. A missing price is ignored: Cable 8 and 8, Screen 210 and 210.
GO
