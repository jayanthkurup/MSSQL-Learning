/* 05-iif-and-choose.sql
   Shows:    IIF and CHOOSE; CHOOSE returns NULL past the end of its list.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    3:49

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

SELECT OrderID, Customer, Amount, Priority,
       IIF(Amount >= 500, 'large', 'other')      AS WithIif,
       CHOOSE(Priority, 'low', 'medium', 'high') AS WithChoose
FROM CaseDemo.Orders
ORDER BY OrderID;
-- Expected: WithIif is 'large' for Ann and Dana. WithChoose is high,
-- medium, low, medium, NULL, low: Eve's priority 4 is past the end of
-- the list, so CHOOSE returns NULL.
GO
