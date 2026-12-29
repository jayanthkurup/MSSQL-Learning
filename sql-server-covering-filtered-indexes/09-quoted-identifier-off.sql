/* 09-quoted-identifier-off.sql
   Shows:    QUOTED_IDENTIFIER off: a change to the filtered index fails, and a list of the old modules; needs script 08.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    6:00

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

SET QUOTED_IDENTIFIER OFF;
GO
UPDATE CoverDemo.Users SET Email = 'ben@example.com' WHERE UserID = 2;
GO
SET QUOTED_IDENTIFIER ON;
GO
UPDATE CoverDemo.Users SET Email = 'ben@example.com' WHERE UserID = 2;
GO
-- A procedure keeps the setting it was created with: list the old ones
SELECT OBJECT_SCHEMA_NAME(object_id) AS SchemaName, OBJECT_NAME(object_id) AS ModuleName
FROM sys.sql_modules
WHERE uses_quoted_identifier = 0;
-- Expected: First update: Msg 1934, UPDATE failed because the following SET options have incorrect settings: 'QUOTED_IDENTIFIER'. Second update: (1 row affected). Then the modules created with the setting off: none from this demo.
GO
