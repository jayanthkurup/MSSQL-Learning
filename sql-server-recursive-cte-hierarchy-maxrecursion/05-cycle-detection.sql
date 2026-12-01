/* 05-cycle-detection.sql
   Shows:    gotcha: a cycle in the data, and how to detect it with a path.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    4:02

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Bad data: Maya (the CEO) now "reports to" Nina, so the chain from
-- Nina never reaches the top. Walking up loops Nina > Leo > Omar >
-- Maya > Nina > ... until MAXRECURSION stops it with error 530.
UPDATE #Employees SET ManagerID = 5 WHERE EmployeeID = 1;

-- Detect it: carry the IDs visited so far in a path, flag a repeat,
-- and stop recursing once a row is flagged.
-- Expected 5 rows: Nina /5/ 0 | Leo /5/4/ 0 | Omar /5/4/2/ 0 |
--   Maya /5/4/2/1/ 0 | Nina /5/4/2/1/5/ 1
WITH Chain AS
(
    SELECT EmployeeID, Name, ManagerID,
           CAST('/' + CAST(EmployeeID AS varchar(10)) + '/' AS varchar(200)) AS IdPath,
           0 AS IsCycle
    FROM #Employees
    WHERE Name = 'Nina'

    UNION ALL

    SELECT m.EmployeeID, m.Name, m.ManagerID,
           CAST(c.IdPath + CAST(m.EmployeeID AS varchar(10)) + '/' AS varchar(200)),
           CASE WHEN c.IdPath LIKE '%/' + CAST(m.EmployeeID AS varchar(10)) + '/%'
                THEN 1 ELSE 0 END
    FROM #Employees AS m
    JOIN Chain      AS c ON m.EmployeeID = c.ManagerID
    WHERE c.IsCycle = 0
)
SELECT Name, IdPath, IsCycle
FROM Chain;

-- Put the data back.
UPDATE #Employees SET ManagerID = NULL WHERE EmployeeID = 1;
