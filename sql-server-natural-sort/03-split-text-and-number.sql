/* 03-split-text-and-number.sql
   Shows:    split the text and the number, and sort by each.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:39

   Run the scripts in order, in a test database.
   Everything is in the SortDemo schema.
   Expected results are in the comments. */

SELECT ItemName,
       LEFT(ItemName, PATINDEX('%[0-9]%', ItemName) - 1) AS Prefix,
       CAST(SUBSTRING(ItemName, PATINDEX('%[0-9]%', ItemName), 20) AS int) AS Num
FROM SortDemo.Item
ORDER BY Prefix, Num;
-- Expected: Item1 1; Item2 2; Item3 3; Item10 10; Item20 20; Item100 100 (prefix Item).
GO
