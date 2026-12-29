/* 05-zero-width-space.sql
   Shows:    nvarchar: the zero-width space (8203) needs its own place.
   Requires: SQL Server 2017+ or Azure SQL Database / Managed Instance
   Video:    3:05

   Run the scripts in order, in a test database.
   Everything is in the HidDemo schema.
   Expected results are in the comments. */

DECLARE @Code nvarchar(12) = N'C001' + NCHAR(8203);
SELECT LEN(@Code) AS LenBefore,
       LEN(TRIM(@Code)) AS AfterTrim,
       LEN(TRIM(TRANSLATE(@Code, NCHAR(8203), N' '))) AS AfterTranslate,
       LEN(LTRIM(RTRIM(REPLACE(@Code, NCHAR(8203), N'')))) AS Before2017;
-- Expected: LenBefore 5; AfterTrim 5; AfterTranslate 4; Before2017 4.
GO
