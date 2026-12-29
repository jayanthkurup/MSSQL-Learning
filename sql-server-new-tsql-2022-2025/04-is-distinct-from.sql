/* 04-is-distinct-from.sql
   Shows:    a comparison that understands NULL.
   Requires: SQL Server 2022+, or Azure SQL Database / Managed Instance
   Video:    2:55

   Run the scripts in order, in a test database.
   Everything is in the NewDemo schema.
   Expected results are in the comments. */

SELECT Name, OldPrice, WebPrice FROM NewDemo.Products
WHERE OldPrice <> WebPrice;

SELECT Name, OldPrice, WebPrice FROM NewDemo.Products
WHERE OldPrice IS DISTINCT FROM WebPrice;
-- Expected: only Mouse from the first query; Cable and Mouse from the second one.
GO
