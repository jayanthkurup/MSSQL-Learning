/* 06-is-inlineable.sql
   Shows:    sys.sql_modules.is_inlineable: can SQL Server 2019 inline the function?.
   Requires: SQL Server 2019+, or Azure SQL Database / Managed Instance
   Video:    3:57

   Run the scripts in order, in a test database. Everything is in
   the Shop schema; 01 rebuilds it, so you can start again any time.
   Expected results are in the comments. */

--    (sys.sql_modules.is_inlineable exists from SQL Server 2019)
SELECT OBJECT_NAME(object_id) AS FunctionName, is_inlineable
FROM sys.sql_modules
WHERE object_id = OBJECT_ID('Shop.WithVat');
-- Expected: WithVat   1
-- 1 means it CAN be inlined: at compatibility level 150+, SQL Server
-- may rewrite the call into the query as a plain expression.
GO
