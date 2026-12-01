/* 02-why-it-hurts.sql
   Shows:    questions the sheet can't answer: searching and summing inside text.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:07

   Run the scripts in order, in one database (a test database). They
   create real tables in a schema called Bakery; episode 11 builds on them.
   Expected results are in the comments. */

-- Which orders include an eclair? Only by searching inside text:
-- Expected 1 row: 1003
SELECT OrderID
FROM Bakery.OrderSheet
WHERE Items LIKE '%Eclair%';
-- And "how many croissants did we sell?" can't be summed at all: the
-- quantities are buried inside strings.
