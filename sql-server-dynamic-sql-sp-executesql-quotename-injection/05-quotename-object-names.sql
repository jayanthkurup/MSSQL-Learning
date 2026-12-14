/* 05-quotename-object-names.sql
   Shows:    object names: COL_LENGTH check and QUOTENAME.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:46

   Run each script as one batch, in a test database. Everything is in
   the DynSqlDemo schema, and nothing outside it is ever changed.
   Expected results are in the comments. */

DECLARE @SortBy sysname = N'Country';
IF COL_LENGTH('DynSqlDemo.Customers', @SortBy) IS NULL
    PRINT N'Not a column: ' + @SortBy;
ELSE
BEGIN
    DECLARE @sql nvarchar(max) =
        N'SELECT CustomerID, Name, Country FROM DynSqlDemo.Customers ORDER BY '
        + QUOTENAME(@SortBy) + N', CustomerID;';
    PRINT @sql;
    EXEC sys.sp_executesql @sql;
END;
-- Expected: 5 rows in Country order: 3 Chen SG, 1 Ann UK, 5 Eve UK,
-- 2 Bob US, 4 Dana US.

SELECT QUOTENAME(N'Name; DROP TABLE DynSqlDemo.Customers') AS Quoted;
-- Expected: [Name; DROP TABLE DynSqlDemo.Customers]
-- One bracketed name, not code. And COL_LENGTH returns NULL for it,
-- so the check above would refuse it before anything runs.
GO
