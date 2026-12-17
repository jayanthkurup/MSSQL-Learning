/* 07-overlapping-ranges.sql
   Shows:    merge overlapping bookings.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    4:14

   Run the scripts in order, in a test database.
   Everything is in the IslandDemo schema.
   Expected results are in the comments. */

WITH Marked AS
(
    SELECT StartDate, EndDate,
           CASE WHEN StartDate <= MAX(EndDate) OVER (ORDER BY StartDate, EndDate
                     ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING)
                THEN 0 ELSE 1 END AS IsStart
    FROM IslandDemo.Bookings
),
Numbered AS
(
    SELECT StartDate, EndDate,
           SUM(IsStart) OVER (ORDER BY StartDate, EndDate
                              ROWS UNBOUNDED PRECEDING) AS Block
    FROM Marked
)
SELECT MIN(StartDate) AS BusyFrom, MAX(EndDate) AS BusyTo, COUNT(*) AS Bookings
FROM Numbered
GROUP BY Block
ORDER BY BusyFrom;
-- Expected: April 1 to 14 (3 bookings), April 20 to 25 (1 booking).
GO
