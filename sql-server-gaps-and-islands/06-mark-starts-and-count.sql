/* 06-mark-starts-and-count.sql
   Shows:    streaks that allow a short break.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    3:44

   Run the scripts in order, in a test database.
   Everything is in the IslandDemo schema.
   Expected results are in the comments. */

WITH Marked AS
(
    SELECT Person, LoginDate,
           CASE WHEN DATEDIFF(DAY, LAG(LoginDate) OVER (PARTITION BY Person
                     ORDER BY LoginDate), LoginDate) <= 3 THEN 0 ELSE 1 END AS IsStart
    FROM IslandDemo.Logins
),
Numbered AS
(
    SELECT Person, LoginDate,
           SUM(IsStart) OVER (PARTITION BY Person ORDER BY LoginDate
                              ROWS UNBOUNDED PRECEDING) AS Streak
    FROM Marked
)
SELECT Person, Streak, MIN(LoginDate) AS StreakStart, MAX(LoginDate) AS StreakEnd
FROM Numbered
GROUP BY Person, Streak
ORDER BY Person, Streak;
-- Expected: one streak each.
GO
