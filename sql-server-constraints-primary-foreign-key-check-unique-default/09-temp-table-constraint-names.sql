/* 09-temp-table-constraint-names.sql
   Shows:    named constraints on temp tables: two sessions clash (Msg 2714, then 1750); leave them unnamed.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    8:27

   Run the scripts in order, in a test database. Several statements fail
   ON PURPOSE; the comment above each says which error to expect.
   Expected results are in the comments. */

-- Needs TWO query windows (two sessions), A and B.
-- WINDOW A: create a temp table with a NAMED primary key.
CREATE TABLE #Basket
(
    BasketID int         NOT NULL CONSTRAINT PK_Basket PRIMARY KEY,
    Item     varchar(30) NOT NULL
);
GO
-- WINDOW B: run exactly the same CREATE TABLE (the lines above).
-- Expected in B: it fails. A temp table's name gets a unique suffix in
-- tempdb, but a constraint name does not, so B collides with A:
--   Msg 2714: There is already an object named 'PK_Basket' in the database.
--   Msg 1750: Could not create constraint or index. See previous errors.

-- The fix: leave temp-table constraints UNNAMED. Run in BOTH windows:
IF OBJECT_ID('tempdb..#Basket') IS NOT NULL DROP TABLE #Basket;
CREATE TABLE #Basket
(
    BasketID int         NOT NULL PRIMARY KEY,
    Item     varchar(30) NOT NULL
);
SELECT name AS ConstraintName
FROM tempdb.sys.objects
WHERE parent_object_id = OBJECT_ID('tempdb..#Basket') AND type = 'PK';
-- Expected: a generated name such as PK__#Basket__...: unique per session,
-- so A and B now each hold their own #Basket at the same time. Temp tables
-- disappear when their session ends.
GO
