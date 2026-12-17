/* 08-isnull-result-not-null.sql
   Shows:    SELECT INTO: ISNULL's column is NOT NULL, COALESCE's is nullable.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    5:51

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

SELECT ISNULL(Discount, 0)   AS WithIsNull,
       COALESCE(Discount, 0) AS WithCoalesce
INTO #Types
FROM NullDemo.Customers;

SELECT c.name AS ColumnName, c.is_nullable
FROM tempdb.sys.columns AS c
WHERE c.object_id = OBJECT_ID('tempdb..#Types')
ORDER BY c.column_id;
-- Expected: WithIsNull 0 (NOT NULL), WithCoalesce 1 (nullable)
DROP TABLE #Types;
GO
