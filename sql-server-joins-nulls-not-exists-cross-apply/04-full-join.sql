/* 04-full-join.sql
   Shows:    FULL JOIN: every guest and every table.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:20

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected 8 rows: the 7 above, plus table 4 with no guest (Name NULL)
SELECT g.Name, t.TableNo, t.Side
FROM #Guests AS g
FULL JOIN #Tables AS t ON t.TableNo = g.TableNo
ORDER BY t.TableNo, g.Name;
-- With ORDER BY t.TableNo, the NULL tables (Finn, Gita) sort first.
