/* 04-calendar-maxrecursion.sql
   Shows:    a calendar for 2024 with no loop, and OPTION (MAXRECURSION).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:30

   Standalone: needs no table.
   Expected results are in the comments. */

-- Every day of 2024: 366 rows (a leap year), which takes 365 recursions.
-- Without the OPTION, the default limit of 100 recursions stops it with
-- error 530: "The maximum recursion 100 has been exhausted before
-- statement completion."
-- Expected 366 rows: 2024-01-01 .. 2024-12-31
WITH Days AS
(
    SELECT CAST('20240101' AS date) AS Day
    UNION ALL
    SELECT DATEADD(day, 1, Day)
    FROM Days
    WHERE Day < '20241231'
)
SELECT Day
FROM Days
OPTION (MAXRECURSION 366);
-- MAXRECURSION goes on the outer statement. 0 means no limit (use with
-- care); the highest number allowed is 32767.
