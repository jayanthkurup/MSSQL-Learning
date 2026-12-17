/* 03-equals-null-vs-is-null.sql
   Shows:    = NULL finds nothing; IS NULL is the test.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:15

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

SELECT COUNT(*) AS EqualsNull FROM NullDemo.Customers WHERE Country = NULL;
-- Expected: 0

SELECT COUNT(*) AS IsNull FROM NullDemo.Customers WHERE Country IS NULL;
-- Expected: 1
GO
