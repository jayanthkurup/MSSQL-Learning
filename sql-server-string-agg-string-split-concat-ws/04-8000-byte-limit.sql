/* 04-8000-byte-limit.sql
   Shows:    a long list fails with Msg 9829, and the max type fixes it.
   Requires: SQL Server 2017+, or Azure SQL Database / Managed Instance
   Video:    3:17

   Run the scripts in order, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

SELECT LEN(STRING_AGG(name, ',')) AS ListLength
FROM sys.all_columns;
-- Expected: an error. Msg 9829, STRING_AGG aggregation result
-- exceeded the limit of 8000 bytes.
GO

SELECT LEN(STRING_AGG(CAST(name AS nvarchar(max)), ',')) AS ListLength
FROM sys.all_columns;
-- Expected: one number, well over 100,000 characters.
GO
