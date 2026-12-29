/* 11-try-cast-and-temp-table.sql
   Shows:    two things the video names: TRY_CAST for split items that aren't numbers,
             and a temp table for long lists. The first query fails on purpose.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    6:43

   Run it after 09 and before 10-cleanup, in a test database.
   Everything is in the StringDemo schema.
   Expected results are in the comments. */

-- 1. The split items are text. Compared with the int column, each one is converted
-- to a number, and 'x' can't be. This query fails on purpose.
DECLARE @ids varchar(50) = '1,x,3';
SELECT CustomerID, FirstName
FROM StringDemo.Customers
WHERE CustomerID IN (SELECT value FROM STRING_SPLIT(@ids, ','));
-- Expected: Msg 245, Conversion failed when converting the varchar value 'x' to data type int.
-- (Ann's row may come back first: the error comes when the query reaches the x.)
GO

-- TRY_CAST turns an item that isn't a number into NULL, which matches nothing.
DECLARE @ids varchar(50) = '1,x,3';
SELECT CustomerID, FirstName
FROM StringDemo.Customers
WHERE CustomerID IN (SELECT TRY_CAST(value AS int) FROM STRING_SPLIT(@ids, ','));
-- Expected: Ann and Cara.
GO

-- 2. SQL Server doesn't look inside the list when it plans the query, and guesses
-- 50 rows. For a long list, put the items into a temp table first: it has a real
-- row count and statistics. Then join to it.
DECLARE @ids varchar(max) = '1,x,3,3';
CREATE TABLE #Ids (CustomerID int NOT NULL PRIMARY KEY);
INSERT INTO #Ids (CustomerID)
SELECT DISTINCT TRY_CAST(value AS int)
FROM STRING_SPLIT(@ids, ',')
WHERE TRY_CAST(value AS int) IS NOT NULL;

SELECT c.CustomerID, c.FirstName
FROM StringDemo.Customers AS c
JOIN #Ids AS i ON i.CustomerID = c.CustomerID;
-- Expected: Ann and Cara.
DROP TABLE #Ids;
GO
