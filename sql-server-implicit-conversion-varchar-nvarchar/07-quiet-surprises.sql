/* 07-quiet-surprises.sql
   Shows:    varchar with no length, and whole-number division.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    5:04

   Run the scripts in order, in a test database.
   Everything is in the ConvDemo schema.
   Expected results are in the comments. */

DECLARE @name varchar = 'Chandra';
SELECT @name                       AS NoLength,
       LEN(CAST(REPLICATE('x', 50) AS varchar)) AS CastNoLength,
       5 / 2                       AS WholeNumbers,
       5 / 2.0                     AS OneDecimal;
-- Expected: C   30   2   2.500000
GO
