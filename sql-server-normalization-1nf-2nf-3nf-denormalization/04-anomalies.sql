/* 04-anomalies.sql
   Shows:    update, delete and insert anomalies in 1NF (rolled back).
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:28

   Run the scripts in order, in one database (a test database). They
   create real tables in a schema called Bakery; episode 11 builds on them.
   Expected results are in the comments. */

-- Update anomaly: Asha's email is stored on four rows. Change one order's...
BEGIN TRANSACTION;
UPDATE Bakery.OrderLines1NF SET CustomerEmail = 'asha.rao@example.com'
WHERE OrderID = 1001;
-- ...and the table now disagrees with itself. Expected 2 rows for Asha:
-- asha.rao@example.com and asha@example.com
SELECT DISTINCT CustomerName, CustomerEmail
FROM Bakery.OrderLines1NF
WHERE CustomerName = 'Asha Rao';
ROLLBACK TRANSACTION;

-- Delete anomaly: delete order 1003 and the eclair's price vanishes too.
BEGIN TRANSACTION;
DELETE FROM Bakery.OrderLines1NF WHERE OrderID = 1003;
-- Expected 0 rows: nothing left says an eclair costs 4.00
SELECT DISTINCT Product, UnitPrice
FROM Bakery.OrderLines1NF
WHERE Product = 'Eclair';
ROLLBACK TRANSACTION;

-- Insert anomaly: a new product, Macaron at 1.50, can't be recorded
-- until somebody orders one: every row needs an OrderID.
