/* 08-filtered-unique-index.sql
   Shows:    stop it at the source: one current address per customer.
   Requires: SQL Server 2008+ or Azure SQL Database / Managed Instance
   Video:    3:45

   Run the scripts in order, in a test database.
   Everything is in the SubDemo schema.
   Expected results are in the comments. */

CREATE UNIQUE INDEX OneCurrentAddress ON SubDemo.Address (CustomerID)
    WHERE IsCurrent = 1;
GO
INSERT INTO SubDemo.Address VALUES (5, 1, 'York', 1);
-- Expected: The index is created; the insert fails with Msg 2601: Cannot insert duplicate key row ... with unique index 'OneCurrentAddress'.
GO
