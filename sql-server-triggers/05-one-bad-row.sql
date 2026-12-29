/* 05-one-bad-row.sql
   Shows:    fails on purpose: error 50001, and nothing changes.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:12

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

UPDATE TriggerDemo.Products SET Price = Price + 20;
-- Expected: error 50001, because the mouse would go up by 80 percent.
GO
SELECT ProductID, Name, Price FROM TriggerDemo.Products;
-- Expected: the same prices as before: 910, 25 and 50.
GO
