/* 08-trusted-constraints.sql
   Shows:    NOCHECK makes a constraint untrusted; WITH CHECK CHECK re-validates it.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    7:05

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- Constraints added or re-enabled WITH NOCHECK aren't checked against
-- existing rows, so SQL Server marks them "not trusted" and the
-- optimizer can't rely on them. Re-validate with WITH CHECK CHECK.
ALTER TABLE Bakery.OrderLines NOCHECK CONSTRAINT FK_OrderLines_Products;
ALTER TABLE Bakery.OrderLines WITH CHECK CHECK CONSTRAINT FK_OrderLines_Products;

-- Expected: every constraint listed with is_not_trusted = 0
SELECT name, is_disabled, is_not_trusted
FROM sys.foreign_keys
WHERE parent_object_id = OBJECT_ID('Bakery.OrderLines')
UNION ALL
SELECT name, is_disabled, is_not_trusted
FROM sys.check_constraints
WHERE parent_object_id = OBJECT_ID('Bakery.OrderLines');
GO
