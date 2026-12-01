/* 02-walk-down-org-chart.sql
   Shows:    walk down the tree: the whole org chart with Level and Path.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    2:29

   Run 01-setup-demo-tables.sql first, in the same query window.
   Expected results are in the comments. */

-- Anchor: the CEO (no manager). Recursive member: everyone whose
-- manager is already in the result. UNION ALL joins the two.
-- Expected 7 rows, in tree order:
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
-- The anchor and recursive columns must have the same types, hence
-- the CASTs to varchar(200) on both sides.
