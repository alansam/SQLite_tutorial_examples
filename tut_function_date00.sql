
-- import invoices table data
.read tut_table_invoices.sql

SELECT 'Function DATE' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. DATE .';

SELECT 'now', date('now') date;

SELECT '2024-04-12 14:30', date('2024-04-12 14:30') date;

SELECT '14:30:00', date('14:30:00') date;

SELECT '2460412.5', date(2460412.5) date;

SELECT '2024-03-01, -1 day', date('2024-03-01', '-1 day') date;

SELECT '2024-02-28, +1 day', date('2024-02-28', '+1 day') date;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. DATE .';

SELECT
    '2024-04-12, start of month, +1 month, -1 day' AS 'date',
  date (
    '2024-04-12',
    'start of month',
    '+1 month',
    '-1 day'
  ) result
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    InvoiceDate,
    total,
    BillingAddress,
    BillingPostalCode,
    BillingCountry
  FROM
    invoices
  WHERE
    InvoiceId = 100
  ;

SELECT
    date(InvoiceDate) InvoiceDate,
    total,
    BillingAddress,
    BillingPostalCode,
    BillingCountry
  FROM
    invoices
  WHERE
    InvoiceId = 100
  ;

