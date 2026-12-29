/* 05-names-with-no-digits.sql
   Shows:    names with no digits: add a zero inside PATINDEX.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    3:30

   Run the scripts in order, in a test database.
   Everything is in the SortDemo schema.
   Expected results are in the comments. */

INSERT INTO SortDemo.Item VALUES ('Widget');
SELECT ItemName,
       LEFT(ItemName, PATINDEX('%[0-9]%', ItemName + '0') - 1) AS Prefix,
       CAST(SUBSTRING(ItemName, PATINDEX('%[0-9]%', ItemName + '0'), 20) AS int) AS Num
FROM SortDemo.Item
ORDER BY Prefix, Num;
-- Expected: Item1, Item2, Item3, Item10, Item20, Item100 (prefix Item), then Widget (prefix Widget, number 0).
GO
