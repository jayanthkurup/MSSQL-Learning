/* 03-left-join.sql
   Shows:    LEFT JOIN: every guest, seated or not.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:58

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected 7 rows: the 5 above, plus Finn NULL and Gita NULL
SELECT g.Name, t.TableNo, t.Side
FROM #Guests AS g
LEFT JOIN #Tables AS t ON t.TableNo = g.TableNo
ORDER BY g.GuestID;
