/* 03-multi-row-identity.sql
   Shows:    a multi-row insert: SCOPE_IDENTITY() returns one ID, OUTPUT INTO a table variable gets them all.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    2:31

   Run the scripts in order, in a test database: each Expected comment
   assumes the scripts before it ran once. 01 rebuilds the Stock schema.
   Expected results are in the comments. */

DECLARE @New TABLE (ProductID int, Sku varchar(20));

INSERT INTO Stock.Products (Sku, Name, Price)
OUTPUT inserted.ProductID, inserted.Sku INTO @New (ProductID, Sku)
VALUES ('SKU-006', 'Plate', 9.00), ('SKU-007', 'Bowl', 7.50),
       ('SKU-008', 'Jug', 12.00);

SELECT SCOPE_IDENTITY() AS LastIdentity;
-- Expected: 8. One value: only the LAST identity of the three.

SELECT ProductID, Sku FROM @New ORDER BY ProductID;
-- Expected (3 rows), every new ID, with its Sku to match it back:
--   6   SKU-006
--   7   SKU-007
--   8   SKU-008
GO
