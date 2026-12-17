/* 03-number-the-copies.sql
   Shows:    ROW_NUMBER, newest first.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    2:03

   Run the scripts in order, in a test database.
   Everything is in the DupDemo schema.
   Expected results are in the comments. */

SELECT ContactID, Email, Phone, UpdatedOn,
       ROW_NUMBER() OVER (PARTITION BY Email
                          ORDER BY UpdatedOn DESC, ContactID DESC) AS CopyNo
FROM DupDemo.Contacts;
-- Expected: seven rows; contacts 3, 5, 4 and 7 have CopyNo 1.
GO
