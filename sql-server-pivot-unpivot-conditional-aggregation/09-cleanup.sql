/* 09-cleanup.sql
   Shows:    drop the two temp tables.
   Requires: SQL Server 2005+, or Azure SQL Database / Managed Instance
   Video:    5:07

   Uses the temp tables from 01-setup-sales-and-targets.sql, which
   belong to one session: run 01 first, in the SAME query window.
   Msg 208 "Invalid object name '#Sales'" means this window is a
   new session (File > Open makes one): run 01 here first.
   Expected results are in the comments. */

IF OBJECT_ID('tempdb..#Sales')   IS NOT NULL DROP TABLE #Sales;
IF OBJECT_ID('tempdb..#Targets') IS NOT NULL DROP TABLE #Targets;
GO
