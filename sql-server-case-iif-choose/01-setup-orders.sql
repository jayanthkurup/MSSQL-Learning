/* 01-setup-orders.sql
   Shows:    six orders, three of them odd on purpose.
   Requires: SQL Server 2016+, or Azure SQL Database / Managed Instance
   Video:    1:28

   Run the scripts in order, in a test database.
   Everything is in the CaseDemo schema.
   Expected results are in the comments. */

IF SCHEMA_ID('CaseDemo') IS NULL EXEC('CREATE SCHEMA CaseDemo');
GO
DROP TABLE IF EXISTS CaseDemo.Orders;
GO
CREATE TABLE CaseDemo.Orders
(
    OrderID  int          NOT NULL PRIMARY KEY,
    Customer varchar(20)  NOT NULL,
    Amount   decimal(8,2) NOT NULL,
    Qty      int          NOT NULL,
    Status   char(1)      NOT NULL,   -- N new, S shipped, C cancelled
    Priority tinyint      NOT NULL    -- 1 low, 2 medium, 3 high
);

INSERT INTO CaseDemo.Orders (OrderID, Customer, Amount, Qty, Status, Priority)
VALUES (1, 'Ann',  950.00, 5, 'S', 3),
       (2, 'Bob',  120.00, 2, 'N', 2),
       (3, 'Chen',  40.00, 1, 'S', 1),
       (4, 'Dana', 600.00, 0, 'C', 2),   -- cancelled: quantity 0
       (5, 'Eve',  250.00, 5, 'N', 4),   -- priority 4: not in the list
       (6, 'Finn',  75.00, 3, 'X', 1);   -- status X: not in the list

SELECT COUNT(*) AS Orders FROM CaseDemo.Orders;
-- Expected: 6
GO
