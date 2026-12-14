/* 06-dynamic-pivot.sql
   Shows:    dynamic PIVOT: the column list from the data, with QUOTENAME and STRING_AGG.
   Requires: SQL Server 2017+, or Azure SQL Database / Managed Instance
   Video:    5:29

   Run each script as one batch, in a test database. Everything is in
   the DynSqlDemo schema, and nothing outside it is ever changed.
   Expected results are in the comments. */

DECLARE @cols nvarchar(max), @sql nvarchar(max);

SELECT @cols = STRING_AGG(CAST(QUOTENAME(Region) AS nvarchar(max)), N', ')
               WITHIN GROUP (ORDER BY Region)
FROM (SELECT DISTINCT Region FROM DynSqlDemo.Sales) AS r;

SET @sql = N'SELECT Qtr, ' + @cols + N'
FROM (SELECT Region, Qtr, Amount FROM DynSqlDemo.Sales) AS s
PIVOT (SUM(Amount) FOR Region IN (' + @cols + N')) AS p
ORDER BY Qtr;';
PRINT @sql;
EXEC sys.sp_executesql @sql;
-- Expected: @cols = [East], [North], [South], [West]; 4 rows:
--   Q1    60   100   100  NULL
--   Q2  NULL   150    90    70
--   Q3  NULL   120  NULL    40
--   Q4  NULL   130   110  NULL
GO
