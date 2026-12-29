/* 06-datalength-and-nvarchar-size.sql
   Shows:    DATALENGTH counts every byte; COL_LENGTH on nvarchar returns bytes.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    3:48

   Run the scripts in order, in a test database.
   Everything is in the TruncDemo schema.
   Expected results are in the comments. */

ALTER TABLE TruncDemo.StageCustomer ADD Note nvarchar(10) NULL;
GO
DECLARE @City varchar(20) = 'Bath   ';   -- three trailing spaces
SELECT LEN(@City) AS LenChars, DATALENGTH(@City) AS DataBytes,
       COL_LENGTH('TruncDemo.StageCustomer', 'Note') AS NoteBytes,
       COL_LENGTH('TruncDemo.StageCustomer', 'Note') / 2 AS NoteChars;
-- Expected: LenChars 4; DataBytes 7; NoteBytes 20; NoteChars 10.
GO
