/* 08-trim.sql
   Shows:    remove spaces, or the characters you name.
   Requires: SQL Server 2017+, or Azure SQL Database / Managed Instance
   Video:    5:24

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

SELECT '[' + TRIM('   SQL Server   ') + ']'    AS Spaces,
       '[' + TRIM('#. ' FROM '## SQL. ') + ']' AS NamedCharacters;
-- Expected: [SQL Server]   [SQL]
GO
