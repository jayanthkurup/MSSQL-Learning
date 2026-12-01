/* 06-third-normal-form.sql
   Shows:    3NF: move customers out; refactor Orders in four steps.
   Requires: SQL Server 2008+, or Azure SQL Database / Managed Instance
   Video:    6:07

   Run the scripts in order, in one database (a test database). They
   create real tables in a schema called Bakery; episode 11 builds on them.
   Expected results are in the comments. */

-- In Orders, CustomerEmail and CustomerCity depend on the customer,
-- not on the order. Move customers out, and keep only their ID.
CREATE TABLE Bakery.Customers
(
    CustomerID int         NOT NULL PRIMARY KEY,
    Name       varchar(40) NOT NULL,
    Email      varchar(60) NOT NULL,
    City       varchar(30) NOT NULL
);

INSERT INTO Bakery.Customers (CustomerID, Name, Email, City)
VALUES (1, 'Asha Rao', 'asha@example.com', 'Pune'),
       (2, 'Ben Ng',   'ben@example.com',  'Leeds');

ALTER TABLE Bakery.Orders ADD CustomerID int NULL;
GO
UPDATE o
SET CustomerID = c.CustomerID
FROM Bakery.Orders AS o
JOIN Bakery.Customers AS c ON c.Email = o.CustomerEmail;

ALTER TABLE Bakery.Orders ALTER COLUMN CustomerID int NOT NULL;
ALTER TABLE Bakery.Orders ADD FOREIGN KEY (CustomerID) REFERENCES Bakery.Customers (CustomerID);
ALTER TABLE Bakery.Orders DROP COLUMN CustomerName, CustomerEmail, CustomerCity;
GO

-- The update anomaly is gone: Asha's email lives in one row.
UPDATE Bakery.Customers SET Email = 'asha.rao@example.com' WHERE CustomerID = 1;
