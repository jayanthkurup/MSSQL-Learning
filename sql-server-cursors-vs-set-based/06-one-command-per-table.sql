/* 06-one-command-per-table.sql
   Shows:    a good use for a cursor.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:06

   Run the scripts in order, in a test database.
   Everything is in the LoopDemo schema.
   Expected results are in the comments. */

SET NOCOUNT ON;
DECLARE @schema sysname, @name sysname, @sql nvarchar(max);

DECLARE t CURSOR LOCAL FAST_FORWARD FOR
    SELECT SCHEMA_NAME(schema_id), name FROM sys.tables WHERE schema_id = SCHEMA_ID('LoopDemo') ORDER BY name;
OPEN t;
FETCH NEXT FROM t INTO @schema, @name;
WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = N'UPDATE STATISTICS ' + QUOTENAME(@schema) + N'.' + QUOTENAME(@name) + N';';
    PRINT @sql;
    EXEC sys.sp_executesql @sql;
    FETCH NEXT FROM t INTO @schema, @name;
END;
CLOSE t;
DEALLOCATE t;
-- Expected: one printed command for each of the two tables.
GO
