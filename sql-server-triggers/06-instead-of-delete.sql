/* 06-instead-of-delete.sql
   Shows:    hide the row instead of deleting it.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    4:14

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER TRIGGER TriggerDemo.trg_Products_Delete
ON TriggerDemo.Products INSTEAD OF DELETE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE p SET IsActive = 0
    FROM TriggerDemo.Products AS p
    JOIN deleted AS d ON d.ProductID = p.ProductID;
END;
GO
DELETE FROM TriggerDemo.Products WHERE ProductID = 3;

SELECT * FROM TriggerDemo.Products;
-- Expected: three rows; the bag is still there, with IsActive 0.
GO
