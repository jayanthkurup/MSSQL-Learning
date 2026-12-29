/* 02-plain-order-by.sql
   Shows:    a plain ORDER BY sorts text character by character.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:19

   Run the scripts in order, in a test database.
   Everything is in the SortDemo schema.
   Expected results are in the comments. */

SELECT ItemName FROM SortDemo.Item ORDER BY ItemName;
-- Expected: Item1, Item10, Item100, Item2, Item20, Item3.
GO
