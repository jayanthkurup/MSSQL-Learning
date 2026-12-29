/* 06-mark-null-before-hashing.sql
   Shows:    a NULL value and an empty string give the same hash, unless you mark the NULL value.
   Requires: SQL Server 2016+ or Azure SQL Database / Managed Instance
   Video:    3:53

   Run the scripts in order, in a test database.
   Everything is in the HashDemo schema.
   Expected results are in the comments. */

DECLARE @NoPhone varchar(10) = NULL, @EmptyPhone varchar(10) = '';
SELECT CASE WHEN HASHBYTES('SHA2_256', CONCAT('Cal', '|', @NoPhone))
              = HASHBYTES('SHA2_256', CONCAT('Cal', '|', @EmptyPhone))
            THEN 'Same' ELSE 'Different' END AS WithoutMarker,
       CASE WHEN HASHBYTES('SHA2_256', CONCAT('Cal', '|', COALESCE(@NoPhone, '~')))
              = HASHBYTES('SHA2_256', CONCAT('Cal', '|', COALESCE(@EmptyPhone, '~')))
            THEN 'Same' ELSE 'Different' END AS WithMarker;
-- Expected: WithoutMarker Same; WithMarker Different.
GO
