/* 10-int-range.sql
   Shows:    how much of the int range each table has used.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    7:13

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

SELECT OBJECT_NAME(object_id) AS TableName, CAST(last_value AS bigint) AS LastValue,
       CAST(100.0 * CAST(last_value AS bigint) / 2147483647 AS decimal(9,6)) AS PercentUsed
FROM sys.identity_columns
WHERE OBJECT_SCHEMA_NAME(object_id) = N'NumberDemo' AND TYPE_NAME(system_type_id) = 'int';
-- Expected: Orders at 1001, OrderLog at 504: a tiny part of the range.
GO
