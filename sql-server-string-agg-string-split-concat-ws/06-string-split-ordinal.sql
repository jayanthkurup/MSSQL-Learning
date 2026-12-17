/* 06-string-split-ordinal.sql
   Shows:    the position of each item.
   Requires: SQL Server 2022+, or Azure SQL Database / Managed Instance
   Video:    4:22

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

SELECT value, ordinal
FROM STRING_SPLIT('Ann,Lee,Madrid', ',', 1)
ORDER BY ordinal;
-- Expected: 3 rows, with positions 1, 2 and 3.
GO
