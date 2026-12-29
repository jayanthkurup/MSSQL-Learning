/* 05-sequence-two-tables.sql
   Shows:    one counter for two tables.
   Requires: SQL Server 2012+, or Azure SQL Database / Managed Instance
   Video:    3:48

   Run the scripts in order, in a test database.
   Everything is in the NumberDemo schema.
   Expected results are in the comments. */

CREATE SEQUENCE NumberDemo.DocumentNo AS int START WITH 1 INCREMENT BY 1;
GO
CREATE TABLE NumberDemo.Invoices
    (DocNo int NOT NULL DEFAULT (NEXT VALUE FOR NumberDemo.DocumentNo) PRIMARY KEY,
     Customer varchar(20) NOT NULL);
CREATE TABLE NumberDemo.CreditNotes
    (DocNo int NOT NULL DEFAULT (NEXT VALUE FOR NumberDemo.DocumentNo) PRIMARY KEY,
     Customer varchar(20) NOT NULL);
GO
INSERT INTO NumberDemo.Invoices (Customer) VALUES ('Ann'), ('Ben');
INSERT INTO NumberDemo.CreditNotes (Customer) VALUES ('Ann');
INSERT INTO NumberDemo.Invoices (Customer) VALUES ('Cara');

SELECT DocNo, Customer, 'Invoice' AS Kind FROM NumberDemo.Invoices
UNION ALL
SELECT DocNo, Customer, 'Credit note' FROM NumberDemo.CreditNotes
ORDER BY DocNo;
-- Expected: 1 to 4, with no number used twice.
GO
