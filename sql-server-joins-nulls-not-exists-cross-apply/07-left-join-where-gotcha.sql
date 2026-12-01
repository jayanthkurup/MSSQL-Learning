/* 07-left-join-where-gotcha.sql
   Shows:    gotcha: a WHERE filter on the right table turns a LEFT JOIN into an inner join.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    5:02

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- "Every guest, and their table if it's on the bride's side"
-- Wrong. Expected 3 rows: Asha, Ben, Esme (Finn, Gita and the groom's guests vanish)
SELECT g.Name, t.TableNo, t.Side
FROM #Guests AS g
LEFT JOIN #Tables AS t ON t.TableNo = g.TableNo
WHERE t.Side = 'Bride'
ORDER BY g.GuestID;

-- Right: put the condition in ON. Expected 7 rows: Asha 1, Ben 1, Esme 3;
-- Chloe, Dan, Finn and Gita with NULL table
SELECT g.Name, t.TableNo, t.Side
FROM #Guests AS g
LEFT JOIN #Tables AS t ON t.TableNo = g.TableNo
                      AND t.Side = 'Bride'
ORDER BY g.GuestID;
