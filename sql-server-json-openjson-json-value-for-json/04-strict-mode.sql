/* 04-strict-mode.sql
   Shows:    the same wrong path, with an error.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    3:23

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

SELECT JSON_VALUE(Payload, 'strict $.customer.City') AS City
FROM JsonDemo.Messages;
-- Expected: an error. Msg 13608, Property cannot be found on the
-- specified JSON path.
GO
