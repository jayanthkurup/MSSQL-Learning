/* 03-sql-injection.sql
   Shows:    SQL injection: OR 1 = 1, then UNION ALL reading another table (reads only).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:35

   Run each script as one batch, in a test database. Everything is in
   the DynSqlDemo schema, and nothing outside it is ever changed.
   Expected results are in the comments. */

DECLARE @Name nvarchar(200) = N''' OR 1 = 1 --';
DECLARE @sql  nvarchar(max) =
    N'SELECT CustomerID, Name FROM DynSqlDemo.Customers WHERE Name = ''' + @Name + N''';';
PRINT @sql;
EXEC (@sql);
-- Expected: all 5 customers. The input closed the quote, added OR 1 = 1,
-- and commented out the rest.

SET @Name = N''' UNION ALL SELECT 0, Name + N'': '' + CAST(Salary AS nvarchar(20)) FROM DynSqlDemo.Staff --';
SET @sql  = N'SELECT CustomerID, Name FROM DynSqlDemo.Customers WHERE Name = ''' + @Name + N''';';
PRINT @sql;
EXEC (@sql);
-- Expected: 2 rows from a table the search never meant to show:
--   0  Rita: 85000
--   0  Sam: 62000
GO
