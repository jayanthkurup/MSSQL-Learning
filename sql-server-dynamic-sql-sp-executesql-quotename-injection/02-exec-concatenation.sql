/* 02-exec-concatenation.sql
   Shows:    EXEC with string concatenation (and PRINT @sql).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:10

   Run each script as one batch, in a test database. Everything is in
   the DynSqlDemo schema, and nothing outside it is ever changed.
   Expected results are in the comments. */

DECLARE @Name nvarchar(200) = N'Ann';
DECLARE @sql  nvarchar(max) =
    N'SELECT CustomerID, Name FROM DynSqlDemo.Customers WHERE Name = ''' + @Name + N''';';
PRINT @sql;
EXEC (@sql);
-- Expected: 1 row:  1  Ann
GO
