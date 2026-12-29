/* 04-clean-and-rejoin.sql
   Shows:    TRANSLATE each odd character to a space, then TRIM.
   Requires: SQL Server 2017+ or Azure SQL Database / Managed Instance
   Video:    2:13

   Run the scripts in order, in a test database.
   Everything is in the HidDemo schema.
   Expected results are in the comments. */

UPDATE HidDemo.ImportOrder
SET CustomerCode = TRIM(TRANSLATE(CustomerCode,
                        CHAR(9) + CHAR(10) + CHAR(13) + CHAR(160), '    '));

SELECT o.OrderID, o.CustomerCode
FROM HidDemo.ImportOrder AS o
JOIN HidDemo.Customer AS c ON c.CustomerCode = o.CustomerCode
ORDER BY o.OrderID;
-- Expected: 6 rows: C001 to C006.
GO
