
-- import invoices table data
.read tut_table_invoices.sql

-- window function LAG
SELECT 'Function LAG' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. LAG .';

CREATE VIEW IF NOT EXISTS CustomerInvoices
AS
SELECT
    CustomerId,
    strftime('%Y', InvoiceDate) Year,
    round(SUM( total ), 2) Total
  FROM
    invoices
  GROUP BY
    CustomerId,
    strftime('%Y', InvoiceDate)
  ;

SELECT
    * 
  FROM
    CustomerInvoices 
  ORDER BY
    CustomerId,
    Year,
    Total
  ;

SELECT
    CustomerId,
    Year,
    Total,
    LAG (Total, 1, 0) OVER (
      ORDER BY Year
    ) PreviousYearTotal
  FROM
    CustomerInvoices
  WHERE
    CustomerId = 4
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    CustomerId,
    year,
    Total,
    LAG (Total, 1, 0) OVER (
      PARTITION BY CustomerId
      ORDER BY Year
    ) PreviousYearTotal
  FROM
    CustomerInvoices
  ;

