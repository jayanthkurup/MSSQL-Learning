/* 04-version-numbers.sql
   Shows:    version numbers: sort each part as a number.
   Requires: SQL Server 2005+ or Azure SQL Database / Managed Instance
   Video:    2:09

   Run the scripts in order, in a test database.
   Everything is in the SortDemo schema.
   Expected results are in the comments. */

SELECT Version FROM SortDemo.Release ORDER BY Version;
GO
SELECT Version,
       CAST(PARSENAME(Version, 2) AS int) AS Major,
       CAST(PARSENAME(Version, 1) AS int) AS Minor
FROM SortDemo.Release
ORDER BY Major, Minor;
-- Expected: Plain: 1.10, 1.2, 1.9, 10.0, 2.0. By parts: 1.2, 1.9, 1.10, 2.0, 10.0.
GO
