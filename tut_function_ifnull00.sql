
SELECT 'Function IFNULL' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. IFNULL .';

CREATE TABLE "customers" (
    [CustomerId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [FirstName] NVARCHAR(40)  NOT NULL,
    [LastName] NVARCHAR(20)  NOT NULL,
    [Company] NVARCHAR(80),
    [Address] NVARCHAR(70),
    [City] NVARCHAR(40),
    [State] NVARCHAR(40),
    [Country] NVARCHAR(40),
    [PostalCode] NVARCHAR(10),
    [Phone] NVARCHAR(24),
    [Fax] NVARCHAR(24),
    [Email] NVARCHAR(60)  NOT NULL,
    [SupportRepId] INTEGER,
    FOREIGN KEY ([SupportRepId]) REFERENCES "employees" ([EmployeeId])
      ON DELETE NO ACTION ON UPDATE NO ACTION
  );
CREATE INDEX [IFK_CustomerSupportRepId] ON "customers" ([SupportRepId]);
CREATE INDEX customers_length_company ON customers (LENGTH(company));

.import --csv tut_customers.csv customers

UPDATE customers
  SET Fax = NULL
  WHERE Fax = '';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT FirstName,
       LastName,
       Fax
  FROM customers
  ORDER BY FirstName;

SELECT FirstName,
       LastName,
       IFNULL(Fax, 'Call:' || Phone) Fax
  FROM customers
  ORDER BY FirstName;

