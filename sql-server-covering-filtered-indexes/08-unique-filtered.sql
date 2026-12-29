/* 08-unique-filtered.sql
   Shows:    many NULL values, but no address twice.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    5:07

   Run the scripts in order, in a test database.
   Everything is in the CoverDemo schema.
   Expected results are in the comments. */

CREATE TABLE CoverDemo.Users (UserID int NOT NULL PRIMARY KEY, Email varchar(50) NULL);
CREATE UNIQUE INDEX UX_Email ON CoverDemo.Users (Email) WHERE Email IS NOT NULL;
INSERT INTO CoverDemo.Users VALUES (1, NULL), (2, NULL), (3, 'ana@example.com');
GO
INSERT INTO CoverDemo.Users VALUES (4, 'ana@example.com');
-- Expected: three users go in, two of them without an address. Then error 2601 for the second 'ana@example.com'.
GO
