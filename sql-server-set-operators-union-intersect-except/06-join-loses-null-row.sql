/* 06-join-loses-null-row.sql
   Shows:    the same question as a join loses the row with a NULL.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    3:55

   Run the scripts in order, in a test database.
   Everything is in the SetDemo schema.
   Expected results are in the comments. */

SELECT o.ProductID, o.Name, o.Price
FROM SetDemo.PricesOld AS o
JOIN SetDemo.PricesNew AS n
  ON n.ProductID = o.ProductID AND n.Name = o.Name AND n.Price = o.Price
ORDER BY o.ProductID;
-- Expected: 2 rows: Kettle and Mug. Cup is missing, because
-- NULL = NULL is not true in a join condition.
GO
