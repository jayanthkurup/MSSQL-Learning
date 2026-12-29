/* 06-number-before-insert.sql
   Shows:    NEXT VALUE FOR into a variable.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    4:09

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

DECLARE @next int = NEXT VALUE FOR NumberDemo.DocumentNo;

INSERT INTO NumberDemo.Invoices (DocNo, Customer) VALUES (@next, 'Dev');

SELECT @next AS NumberFirst, name, current_value, is_cached
FROM sys.sequences WHERE name = 'DocumentNo';
-- Expected: 5, and current_value 5.
GO
