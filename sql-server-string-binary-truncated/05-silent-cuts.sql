/* 05-silent-cuts.sql
   Shows:    variables and CAST cut the value with no error.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    2:50

   Run the scripts in order, in a test database.
   Everything is in the TruncDemo schema.
   Expected results are in the comments. */

DECLARE @City varchar(10) = 'Stoke-on-Trent';
SELECT @City AS FromVariable,
       CAST('Stoke-on-Trent' AS varchar(10)) AS FromCast;
-- Expected: Stoke-on-T and Stoke-on-T.
GO
