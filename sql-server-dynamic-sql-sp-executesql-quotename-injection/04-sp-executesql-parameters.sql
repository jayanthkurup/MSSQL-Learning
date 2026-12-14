/* 04-sp-executesql-parameters.sql
   Shows:    the fix: sp_executesql with a parameter.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:54

   Run each script as one batch, in a test database. Everything is in
   the DynSqlDemo schema, and nothing outside it is ever changed.
   Expected results are in the comments. */

DECLARE @sql nvarchar(max) =
    N'SELECT CustomerID, Name FROM DynSqlDemo.Customers WHERE Name = @Name;';

EXEC sys.sp_executesql @sql, N'@Name nvarchar(200)', @Name = N'Ann';
-- Expected: 1 row:  1  Ann

EXEC sys.sp_executesql @sql, N'@Name nvarchar(200)', @Name = N''' OR 1 = 1 --';
-- Expected: 0 rows. The input is only ever a value, never code.
GO
