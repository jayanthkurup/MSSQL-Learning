/* 02-scope-identity.sql
   Shows:    which function reads the right number.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    1:54

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

INSERT INTO NumberDemo.Orders (Customer) VALUES ('Ann');

SELECT SCOPE_IDENTITY() AS ScopeIdentity, @@IDENTITY AS GlobalIdentity;
-- Expected: 1 and 500. The trigger wrote to the log after us.
GO
