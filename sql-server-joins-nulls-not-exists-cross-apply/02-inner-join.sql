/* 02-inner-join.sql
   Shows:    INNER JOIN: only guests who have a table.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:31

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected 5 rows: Asha 1, Ben 1, Chloe 2, Dan 2, Esme 3 (Finn and Gita are missing)
SELECT g.Name, t.TableNo, t.Side
FROM #Guests AS g
INNER JOIN #Tables AS t ON t.TableNo = g.TableNo
ORDER BY g.GuestID;
