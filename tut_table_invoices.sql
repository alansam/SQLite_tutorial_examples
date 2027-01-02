
SELECT 'Define invoices' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. invoices .';

CREATE TABLE "invoices" (
    [InvoiceId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [CustomerId] INTEGER  NOT NULL,
    [InvoiceDate] DATETIME  NOT NULL,
    [BillingAddress] NVARCHAR(70),
    [BillingCity] NVARCHAR(40),
    [BillingState] NVARCHAR(40),
    [BillingCountry] NVARCHAR(40),
    [BillingPostalCode] NVARCHAR(10),
    [Total] NUMERIC(10,2)  NOT NULL,
    FOREIGN KEY ([CustomerId]) REFERENCES "customers" ([CustomerId])
      ON DELETE NO ACTION ON UPDATE NO ACTION
  );
CREATE INDEX [IFK_InvoiceCustomerId] ON "invoices" ([CustomerId]);

.import --csv work/tut_invoices.csv invoices

.schema invoices

SELECT count(*) 'linecount' FROM invoices;

