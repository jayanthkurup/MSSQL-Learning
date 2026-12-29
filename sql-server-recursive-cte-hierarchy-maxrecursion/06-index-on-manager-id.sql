/* 06-index-on-manager-id.sql
   Shows:    the index on ManagerID that the video names: each level of the walk down
             finds the direct reports of the level before with a seek.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    6:17

   Run 01-setup-employees.sql first, in the same query window. Turn on the actual
   execution plan (Ctrl+M in SSMS) and look at the recursive part of the plan.
   Expected results are in the comments. */

CREATE INDEX IX_Employees_Manager ON #Employees (ManagerID) INCLUDE (Name);

-- The walk down from 02. Expected: the same 7 rows, in tree order:
--   Maya 0 | Omar 1 | Leo 2 | Nina 3 | Raj 3 | Priya 1 | Sara 2
WITH OrgChart AS
(
    SELECT EmployeeID, Name, 0 AS Level,
           CAST(Name AS varchar(200)) AS Path
    FROM #Employees
    WHERE ManagerID IS NULL                          -- anchor

    UNION ALL

    SELECT e.EmployeeID, e.Name, o.Level + 1,
           CAST(o.Path + ' > ' + e.Name AS varchar(200))
    FROM #Employees AS e
    JOIN OrgChart   AS o ON e.ManagerID = o.EmployeeID  -- recursive member
)
SELECT Name, Level, Path
FROM OrgChart
ORDER BY Path;

DROP INDEX IX_Employees_Manager ON #Employees;   -- #Employees is back as 01 made it
