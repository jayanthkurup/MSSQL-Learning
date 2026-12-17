/* 07-aggregates-skip-nulls.sql
   Shows:    COUNT(*) vs COUNT(column), and two different averages.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    4:52

   Run the scripts in order, in a test database.
   Everything is in the NullDemo schema.
   Expected results are in the comments. */

SELECT COUNT(*)                   AS AllRows,
       COUNT(Discount)            AS WithDiscount,
       AVG(Discount)              AS AvgSkippingNulls,
       AVG(ISNULL(Discount, 0))   AS AvgNullsAsZero
FROM NullDemo.Customers;
-- Expected: 5   3   5.000000   3.000000
-- (10 + 0 + 5) / 3 = 5, but (10 + 0 + 0 + 0 + 5) / 5 = 3.
GO
