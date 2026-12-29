/* 04-price-limit-trigger.sql
   Shows:    a rule that compares old and new.
   Requires: SQL Server 2016 SP1+, or Azure SQL Database / Managed Instance
   Video:    3:12

   Run the scripts in order, in a test database.
   Everything is in the TriggerDemo schema.
   Expected results are in the comments. */

CREATE OR ALTER TRIGGER TriggerDemo.trg_Products_Limit
ON TriggerDemo.Products AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT * FROM inserted AS i
               JOIN deleted AS d ON d.ProductID = i.ProductID
               WHERE i.Price > d.Price * 1.5)
        THROW 50001, 'A price may not go up by more than half.', 1;
END;
GO
