/* 05-anti-join-not-exists.sql
   Shows:    anti-join: empty tables with NOT EXISTS, and with LEFT JOIN ... IS NULL.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:39

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected 1 row: table 4
SELECT t.TableNo, t.Side
FROM #Tables AS t
WHERE NOT EXISTS (SELECT 1 FROM #Guests AS g WHERE g.TableNo = t.TableNo);

-- The same with LEFT JOIN ... IS NULL. Expected 1 row: table 4
SELECT t.TableNo, t.Side
FROM #Tables AS t
LEFT JOIN #Guests AS g ON g.TableNo = t.TableNo
WHERE g.GuestID IS NULL;
