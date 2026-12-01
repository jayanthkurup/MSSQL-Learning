/* 03-walk-up-reporting-chain.sql
   Shows:    walk up the tree: everyone Nina reports to.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    3:02

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Expected 4 rows: Nina 0, Leo 1, Omar 2, Maya 3
WITH Chain AS
(
    SELECT EmployeeID, Name, ManagerID, 0 AS Steps
    FROM #Employees
    WHERE Name = 'Nina'

    UNION ALL

    SELECT m.EmployeeID, m.Name, m.ManagerID, c.Steps + 1
    FROM #Employees AS m
    JOIN Chain      AS c ON m.EmployeeID = c.ManagerID
)
SELECT Name, Steps
FROM Chain
ORDER BY Steps;
