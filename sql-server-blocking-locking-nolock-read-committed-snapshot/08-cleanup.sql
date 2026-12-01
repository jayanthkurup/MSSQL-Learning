/* 08-cleanup.sql
   Shows:    WINDOW A: drop the LockDemo database (run it only if 01 created it).
   Requires: SQL Server 2005+, or Azure SQL Managed Instance (not Azure SQL Database)
   Video:    4:57

   Needs TWO query windows, A and B. Run the steps in order, one at a
   time, in the window each comment names. Use a test server.
   Expected results are in the comments. */

USE master;
ALTER DATABASE LockDemo SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
DROP DATABASE LockDemo;
