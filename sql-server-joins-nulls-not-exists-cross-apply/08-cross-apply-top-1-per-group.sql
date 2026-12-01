/* 08-cross-apply-top-1-per-group.sql
   Shows:    CROSS APPLY and OUTER APPLY: the first reply at each table.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    5:58

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- The first guest to RSVP at each table.
-- Expected 3 rows: table 1 Ben (2024-05-01), table 2 Chloe (2024-05-03),
-- table 3 Esme (2024-05-04). Table 4 has no guests, so CROSS APPLY drops it.
SELECT t.TableNo, f.Name, f.RSVPDate
FROM #Tables AS t
CROSS APPLY (SELECT TOP (1) g.Name, g.RSVPDate
             FROM #Guests AS g
             WHERE g.TableNo = t.TableNo
             ORDER BY g.RSVPDate) AS f
ORDER BY t.TableNo;

-- OUTER APPLY keeps table 4, with NULLs (like a LEFT JOIN). Expected 4 rows.
SELECT t.TableNo, f.Name, f.RSVPDate
FROM #Tables AS t
OUTER APPLY (SELECT TOP (1) g.Name, g.RSVPDate
             FROM #Guests AS g
             WHERE g.TableNo = t.TableNo
             ORDER BY g.RSVPDate) AS f
ORDER BY t.TableNo;
