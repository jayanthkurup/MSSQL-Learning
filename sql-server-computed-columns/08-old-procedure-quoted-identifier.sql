/* 08-old-procedure-quoted-identifier.sql
   Shows:    a procedure created with QUOTED_IDENTIFIER off keeps it, its update fails, and the fix; needs script 04.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    6:11

   Run the scripts in order, in a test database.
   Everything is in the ComputedDemo schema.
   Expected results are in the comments. */

SET QUOTED_IDENTIFIER OFF;
GO
CREATE OR ALTER PROCEDURE ComputedDemo.OldFix AS
    UPDATE ComputedDemo.Orders SET Email = 'user100@example.com' WHERE OrderID = 100;
GO
SET QUOTED_IDENTIFIER ON;
GO
SELECT OBJECT_NAME(object_id) AS ModuleName, uses_quoted_identifier
FROM sys.sql_modules
WHERE object_id = OBJECT_ID('ComputedDemo.OldFix');
EXEC ComputedDemo.OldFix;
GO
-- The fix: create it again, with the setting on
CREATE OR ALTER PROCEDURE ComputedDemo.OldFix AS
    UPDATE ComputedDemo.Orders SET Email = 'user100@example.com' WHERE OrderID = 100;
GO
EXEC ComputedDemo.OldFix;
-- Expected: OldFix 0 (uses_quoted_identifier); then Msg 1934, UPDATE failed because the following SET options have incorrect settings: 'QUOTED_IDENTIFIER'. After the fix: (1 row affected).
GO
