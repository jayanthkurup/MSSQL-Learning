/* 07-not-inlineable.sql
   Shows:    GETDATE() inside a function blocks inlining (is_inlineable = 0).
   Requires: SQL Server 2019+, or Azure SQL Database / Managed Instance
   Video:    4:30

   Run the scripts in order, in a test database. Everything is in
   the Shop schema; 01 rebuilds it, so you can start again any time.
   Expected results are in the comments. */

CREATE OR ALTER FUNCTION Shop.DaysSince (@Since date)
RETURNS int
AS
BEGIN
    RETURN DATEDIFF(day, @Since, GETDATE());   -- time-dependent
END;
GO

SELECT OBJECT_NAME(object_id) AS FunctionName, is_inlineable
FROM sys.sql_modules
WHERE object_id IN (OBJECT_ID('Shop.WithVat'), OBJECT_ID('Shop.DaysSince'))
ORDER BY FunctionName;
-- Expected:
--   DaysSince   0
--   WithVat     1
GO
