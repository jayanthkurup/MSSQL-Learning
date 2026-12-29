/* 05-filtered-index.sql
   Shows:    a filtered index, the one with a WHERE clause that the video names: it covers
             a query that only reads part of the table, with far fewer pages.
   Requires: SQL Server 2008+ (series: SQL Server 2008+ or Azure SQL)
   Video:    5:01

   Run 01-setup-orders.sql first, in the same query window. */

-- A report that only ever reads December 2025, and the same index without
-- WHERE, to compare the sizes.
CREATE NONCLUSTERED INDEX IX_Orders_Dec2025 ON #Orders (OrderDate) INCLUDE (Amount)
    WHERE OrderDate >= '20251201';
CREATE NONCLUSTERED INDEX IX_Orders_Date ON #Orders (OrderDate) INCLUDE (Amount);

SELECT i.name AS IndexName, MAX(p.rows) AS IndexRows, SUM(a.used_pages) AS Pages
FROM tempdb.sys.indexes AS i
JOIN tempdb.sys.partitions AS p ON p.object_id = i.object_id AND p.index_id = i.index_id
JOIN tempdb.sys.allocation_units AS a ON a.container_id = p.partition_id
WHERE i.object_id = OBJECT_ID('tempdb..#Orders')
  AND i.name IN ('IX_Orders_Dec2025', 'IX_Orders_Date')
GROUP BY i.name;
-- Expected: IX_Orders_Date 100000 rows, about 290 pages;
--           IX_Orders_Dec2025 4101 rows, about 17 pages.

-- The December report. With both indexes in place, SQL Server may read either one:
-- for this range, each reads about the same few pages. So drop the full-size index
-- first: the plan then reads IX_Orders_Dec2025, the small one.
DROP INDEX IX_Orders_Date ON #Orders;
SELECT COUNT(*) AS Orders, SUM(Amount) AS Total
FROM #Orders
WHERE OrderDate >= '20251215';
-- Expected: 2183 | 567193.00

DROP INDEX IX_Orders_Dec2025 ON #Orders;   -- #Orders is back as 01 made it
