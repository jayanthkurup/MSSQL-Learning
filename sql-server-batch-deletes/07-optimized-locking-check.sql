/* 07-optimized-locking-check.sql
   Shows:    is optimized locking on? (switching it on needs SQL Server 2025).
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    6:36

   Run the scripts in order, in a test database.
   Everything is in the BatchDemo schema.
   Expected results are in the comments. */

SELECT DATABASEPROPERTYEX(DB_NAME(), 'IsOptimizedLockingOn') AS IsOptimizedLockingOn;
-- SQL Server 2025 (not run here, this server is 2022):
-- ALTER DATABASE CURRENT SET ACCELERATED_DATABASE_RECOVERY = ON;
-- ALTER DATABASE CURRENT SET OPTIMIZED_LOCKING = ON;
-- Expected: NULL on SQL Server 2022 (not available there).
GO
