/* 04-islands-group-the-streaks.sql
   Shows:    one row per streak (a repeated day breaks one).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:47

   Run the scripts in order, in a test database.
   Everything is in the IslandDemo schema.
   Expected results are in the comments. */

WITH Marked AS
(
    SELECT Person, LoginDate,
           DATEADD(DAY, -ROW_NUMBER() OVER (PARTITION BY Person ORDER BY LoginDate),
                   LoginDate) AS GroupDate
    FROM IslandDemo.Logins
)
SELECT Person, MIN(LoginDate) AS StreakStart, MAX(LoginDate) AS StreakEnd,
       COUNT(*) AS Days
FROM Marked
GROUP BY Person, GroupDate
ORDER BY Person, StreakStart, StreakEnd;
-- Expected: Ann 3 and 2 days. Ben wrongly has two streaks, 1 and 4 days.
GO
