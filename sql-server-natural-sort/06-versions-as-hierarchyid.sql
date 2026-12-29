/* 06-versions-as-hierarchyid.sql
   Shows:    any number of parts: sort versions as hierarchyid paths.
   Requires: SQL Server 2008+ or Azure SQL Database / Managed Instance
   Video:    3:53

   Run the scripts in order, in a test database.
   Everything is in the SortDemo schema.
   Expected results are in the comments. */

INSERT INTO SortDemo.Release VALUES ('1.9.12'), ('1.10.2');
SELECT Version
FROM SortDemo.Release
ORDER BY CAST('/' + REPLACE(Version, '.', '/') + '/' AS hierarchyid);
-- Expected: 1.2, 1.9, 1.9.12, 1.10, 1.10.2, 2.0, 10.0.
GO
