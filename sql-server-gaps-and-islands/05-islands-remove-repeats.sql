/* 05-islands-remove-repeats.sql
   Shows:    the same with repeated days removed.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:14

   Run the scripts in order, in a test database.
   Everything is in the IslandDemo schema.
   Expected results are in the comments. */

WITH Marked AS
(
    SELECT Person, LoginDate,
           DATEADD(DAY, -ROW_NUMBER() OVER (PARTITION BY Person ORDER BY LoginDate),
                   LoginDate) AS GroupDate
    FROM (SELECT DISTINCT Person, LoginDate FROM IslandDemo.Logins) AS d
)
SELECT Person, MIN(LoginDate) AS StreakStart, MAX(LoginDate) AS StreakEnd,
       COUNT(*) AS Days
FROM Marked
GROUP BY Person, GroupDate
ORDER BY Person, StreakStart, StreakEnd;
-- Expected: Ann 3 and 2 days, Ben 4 days.
GO
