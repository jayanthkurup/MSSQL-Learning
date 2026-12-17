/* 06-unique-constraint.sql
   Shows:    a rule that keeps them out.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    3:25

   Run the scripts in order, in a test database.
   Everything is in the DupDemo schema.
   Expected results are in the comments. */

ALTER TABLE DupDemo.Contacts
    ADD CONSTRAINT UQ_Contacts_Email UNIQUE (Email);
GO
