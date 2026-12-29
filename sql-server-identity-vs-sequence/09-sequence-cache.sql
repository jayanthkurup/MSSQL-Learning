/* 09-sequence-cache.sql
   Shows:    choose the cache of a sequence, or NO CACHE.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    6:42

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

ALTER SEQUENCE NumberDemo.DocumentNo CACHE 10;
SELECT name, is_cached, cache_size FROM sys.sequences WHERE name = N'DocumentNo';

ALTER SEQUENCE NumberDemo.DocumentNo NO CACHE;
SELECT name, is_cached, cache_size FROM sys.sequences WHERE name = N'DocumentNo';
-- Expected: cached, 10 numbers at a time; then not cached at all.
GO
