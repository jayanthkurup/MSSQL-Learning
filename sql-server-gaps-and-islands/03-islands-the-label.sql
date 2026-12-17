/* 03-islands-the-label.sql
   Shows:    the date minus a row number.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:14

   Run the scripts in order, in a test database.
   Everything is in the IslandDemo schema.
   Expected results are in the comments. */

SELECT LoginDate,
       ROW_NUMBER() OVER (ORDER BY LoginDate) AS RowNo,
       DATEADD(DAY, -ROW_NUMBER() OVER (ORDER BY LoginDate), LoginDate) AS GroupDate
FROM IslandDemo.Logins
WHERE Person = 'Ann';
-- Expected: 2026-02-28 on three rows, then 2026-03-02 on two.
GO
