/* 03-find-hidden-characters.sql
   Shows:    compare lengths, and show the first odd character.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    1:33

   Run the scripts in order, in a test database.
   Everything is in the HidDemo schema.
   Expected results are in the comments. */

SELECT OrderID, '[' + CustomerCode + ']' AS Shown,
       LEN(CustomerCode) AS Len, DATALENGTH(CustomerCode) AS Bytes,
       ASCII(SUBSTRING(CustomerCode,
             PATINDEX('%[^A-Z0-9]%', CustomerCode COLLATE Latin1_General_BIN), 1)) AS OddCode
FROM HidDemo.ImportOrder
WHERE PATINDEX('%[^A-Z0-9]%', CustomerCode COLLATE Latin1_General_BIN) > 0
ORDER BY OrderID;
-- Expected: 2 [C002 ] 4 5 32; 3 [ C003] 5 5 32; 4 5 5 160; 5 6 6 13; 6 5 5 9.
GO
