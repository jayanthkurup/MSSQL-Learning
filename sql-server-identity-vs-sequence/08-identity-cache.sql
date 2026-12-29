/* 08-identity-cache.sql
   Shows:    switch off the IDENTITY cache, then set it back.
   Requires: SQL Server 2017+, or Azure SQL Database / Managed Instance
   Video:    5:44

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

SELECT name, value FROM sys.database_scoped_configurations
WHERE name = N'IDENTITY_CACHE';

ALTER DATABASE SCOPED CONFIGURATION SET IDENTITY_CACHE = OFF;

SELECT name, value FROM sys.database_scoped_configurations
WHERE name = N'IDENTITY_CACHE';

ALTER DATABASE SCOPED CONFIGURATION SET IDENTITY_CACHE = ON;
-- Expected: 1 (on, the default), then 0. The last line sets it back.
GO
