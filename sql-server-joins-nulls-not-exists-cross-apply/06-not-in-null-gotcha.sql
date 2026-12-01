/* 06-not-in-null-gotcha.sql
   Shows:    gotcha: NOT IN returns no rows when the subquery holds a NULL, and the fix.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:04

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected 0 rows! #Guests.TableNo contains NULL (Finn, Gita), so
-- TableNo NOT IN (1, 1, 2, 2, 3, NULL, NULL) is never TRUE: comparing
-- 4 <> NULL is UNKNOWN, and NOT IN needs every comparison to be TRUE.
SELECT t.TableNo, t.Side
FROM #Tables AS t
WHERE t.TableNo NOT IN (SELECT g.TableNo FROM #Guests AS g);

-- Fix: use NOT EXISTS (section 5), or filter the NULLs out. Expected 1 row: table 4
SELECT t.TableNo, t.Side
FROM #Tables AS t
WHERE t.TableNo NOT IN (SELECT g.TableNo FROM #Guests AS g
                        WHERE g.TableNo IS NOT NULL);
