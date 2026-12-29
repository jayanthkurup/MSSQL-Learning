/* 10-query-store-hints-and-psp.sql
   Shows:    what the video names for SQL Server 2022: a Query Store hint that adds
             RECOMPILE to the procedure's query without changing its code; and where
             Parameter Sensitive Plan optimization is switched on.
   Requires: SQL Server 2022+, or Azure SQL Database / Managed Instance
   Video:    6:27

   Run it after 02 (it needs the procedure), and before 09. Everything is in the
   SniffDemo schema. Expected results are in the comments. */

-- 1. Parameter Sensitive Plan optimization needs compatibility level 160 and the
-- database setting, which is ON unless somebody switched it off.
SELECT compatibility_level FROM sys.databases WHERE database_id = DB_ID();
SELECT name, value FROM sys.database_scoped_configurations
WHERE name = 'PARAMETER_SENSITIVE_PLAN_OPTIMIZATION';
-- Expected: 160 or higher (new databases on SQL Server 2025 and Azure SQL Database start at 170);
-- if lower, test your queries before you raise it. Then 1.
GO

-- 2. Query Store hints need Query Store (ON by default for new databases from
-- SQL Server 2022). Run the procedure once, so Query Store knows its query.
ALTER DATABASE CURRENT SET QUERY_STORE = ON;
GO
EXEC SniffDemo.GetOrders @CustomerID = 2;
GO
DECLARE @query bigint = (SELECT MAX(query_id) FROM sys.query_store_query
                         WHERE object_id = OBJECT_ID('SniffDemo.GetOrders'));
EXEC sys.sp_query_store_set_hints @query_id = @query, @query_hints = N'OPTION (RECOMPILE)';
SELECT query_id, query_hint_text FROM sys.query_store_query_hints WHERE query_id = @query;
-- Expected: one row, OPTION (RECOMPILE)
GO

-- Now each call gets its own plan, as with OPTION (RECOMPILE) in 05, and the
-- procedure's code is unchanged. Compare the reads in the Messages tab with 04.
SET STATISTICS IO ON;
EXEC SniffDemo.GetOrders @CustomerID = 1;      -- 99,000 rows: a scan
EXEC SniffDemo.GetOrders @CustomerID = 2;      -- 1 row: a seek
SET STATISTICS IO OFF;
-- Expected in Messages: Orders, 361 logical reads for customer 1, then 4 for customer 2.
GO

-- 3. Remove the hint again.
DECLARE @query bigint = (SELECT MAX(query_id) FROM sys.query_store_query
                         WHERE object_id = OBJECT_ID('SniffDemo.GetOrders'));
EXEC sys.sp_query_store_clear_hints @query_id = @query;
SELECT COUNT(*) AS HintsLeft FROM sys.query_store_query_hints WHERE query_id = @query;
-- Expected: 0. (Query Store stays on: from SQL Server 2022 that's the default.)
GO
