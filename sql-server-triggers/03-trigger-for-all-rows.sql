/* 03-trigger-for-all-rows.sql
   Shows:    the fix: join inserted to deleted.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    2:38

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER TRIGGER TriggerDemo.trg_Products_Price
ON TriggerDemo.Products AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO TriggerDemo.PriceLog (ProductID, OldPrice, NewPrice)
    SELECT i.ProductID, d.Price, i.Price
    FROM inserted AS i
    JOIN deleted AS d ON d.ProductID = i.ProductID
    WHERE i.Price <> d.Price;
END;
GO
DELETE FROM TriggerDemo.PriceLog;
UPDATE TriggerDemo.Products SET Price = Price + 5;

SELECT * FROM TriggerDemo.PriceLog ORDER BY ProductID;
-- Expected: three rows.
GO
