/* 09-index-for-the-numbering.sql
   Shows:    the index on the person and the date that the video names: the row numbers
             are counted in index order, so the plan has no Sort before them.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    5:11

   Run it after 01 and before 08-cleanup, in a test database.
   Everything is in the IslandDemo schema.
   Expected results are in the comments. */

CREATE INDEX IX_Logins_Person_Date ON IslandDemo.Logins (Person, LoginDate);
GO
-- The streaks from 05. In the actual plan (Ctrl+M in SSMS), the logins are read
-- from IX_Logins_Person_Date in order: no Sort before the row numbers.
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
