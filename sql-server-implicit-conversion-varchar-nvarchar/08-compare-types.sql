/* 08-compare-types.sql
   Shows:    list each column's type, length and collation.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    5:37

   Run the scripts in order, in a test database.
   Everything is in the ConvDemo schema.
   Expected results are in the comments. */

SELECT c.name AS ColumnName, t.name AS TypeName, c.max_length, c.collation_name
FROM sys.columns AS c
JOIN sys.types   AS t ON t.user_type_id = c.user_type_id
WHERE c.object_id = OBJECT_ID('ConvDemo.Customers')
ORDER BY c.column_id;
-- Expected: 4 rows. The three text columns are varchar, two collations.
-- max_length is in bytes: an nvarchar(20) column shows 40.
GO
