/* 03-wrong-path-gives-null.sql
   Shows:    a wrong path gives NULL, with no error.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    2:44

   Run the scripts in order, in a test database.
   Everything is in the JsonDemo schema.
   Expected results are in the comments. */

SELECT JSON_VALUE(Payload, '$.customer.city') AS RightPath,
       JSON_VALUE(Payload, '$.customer.City') AS WrongCase,
       JSON_VALUE(Payload, '$.customer')      AS NotASingleValue
FROM JsonDemo.Messages;
-- Expected: Madrid   NULL   NULL
GO
