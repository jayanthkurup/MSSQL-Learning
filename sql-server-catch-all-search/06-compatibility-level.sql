/* 06-compatibility-level.sql
   Shows:    read the database's compatibility level (170 on SQL Server 2025 is a comment).
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    5:56

   Run the scripts in order, in a test database.
   Everything is in the SearchDemo schema.
   Expected results are in the comments. */

SELECT compatibility_level
FROM sys.databases
WHERE database_id = DB_ID();
-- SQL Server 2025 and Azure SQL Database (not run here, this server is 2022):
-- ALTER DATABASE CURRENT SET COMPATIBILITY_LEVEL = 170;
-- Expected: compatibility_level 160 on SQL Server 2022 (your database may show another level).
GO
