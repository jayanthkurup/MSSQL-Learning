/* 06-compatibility-level.sql
   Shows:    after an upgrade: read the level, then raise it (changes the current database).
   Requires: SQL Server 2022+, or Azure SQL Database / Managed Instance
   Video:    6:09

   Run the scripts in order, in a test database.
   Everything is in the NewDemo schema.
   Expected results are in the comments. */

SELECT compatibility_level
FROM sys.databases
WHERE database_id = DB_ID();
-- Raise it only if it is lower. For 170 (SQL Server 2025), change both numbers.
IF (SELECT compatibility_level FROM sys.databases WHERE database_id = DB_ID()) < 160
    ALTER DATABASE CURRENT SET COMPATIBILITY_LEVEL = 160;
-- Expected: compatibility_level 160 on SQL Server 2022, so the IF skips the ALTER. A database at 170 stays at 170.
GO
