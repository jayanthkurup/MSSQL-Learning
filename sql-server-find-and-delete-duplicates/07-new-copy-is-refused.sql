/* 07-new-copy-is-refused.sql
   Shows:    fails on purpose: Msg 2627.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    3:25

   Run the scripts in order, in a test database.
   Everything is in the DupDemo schema.
   Expected results are in the comments. */

INSERT INTO DupDemo.Contacts (Email, Phone, UpdatedOn)
VALUES ('ann@example.com', '555-0100', '2026-06-01');
-- Expected: Msg 2627, a violation of the unique constraint.
GO
