/* 06-index-size.sql
   Shows:    entries and pages of each index.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    4:05

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

SELECT i.name, SUM(p.row_count) AS Entries, SUM(p.used_page_count) AS Pages
FROM sys.indexes AS i
JOIN sys.dm_db_partition_stats AS p ON p.object_id = i.object_id AND p.index_id = i.index_id
WHERE i.object_id = OBJECT_ID('CoverDemo.Orders')
GROUP BY i.name ORDER BY Pages DESC;
-- Expected: the table has 5,906 pages, IX_Customer about 530, and IX_Open about 10.
GO
