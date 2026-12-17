/* 08-for-json-null-values.sql
   Shows:    NULL values are left out, unless you ask.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    5:14

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

SELECT (SELECT 'Ann' AS [name], CAST(NULL AS varchar(20)) AS [phone]
        FOR JSON PATH) AS LeftOut,
       (SELECT 'Ann' AS [name], CAST(NULL AS varchar(20)) AS [phone]
        FOR JSON PATH, INCLUDE_NULL_VALUES) AS Included;
-- Expected: the phone is missing, then "phone":null
GO
