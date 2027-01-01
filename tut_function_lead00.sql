
-- import invoices table data
.read tut_table_invoices.sql

-- window function LEAD
SELECT 'Function LEAD' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. LEAD .';

CREATE VIEW IF NOT EXISTS CustomerInvoices
AS
SELECT
    CustomerId,
    strftime('%Y', InvoiceDate) Year,
    round(SUM( total ), 2) Total
  FROM
    invoices
  GROUP BY
    CustomerId, strftime('%Y', InvoiceDate)
  ;

SELECT
    *
  FROM
    CustomerInvoices
  ORDER BY
    CustomerId,
    year,
    Total
  ;

SELECT
    CustomerId,
    Year,
    Total,
    LEAD ( Total, 1, 0 ) OVER (
      ORDER BY Year
    ) NextYearTotal
  FROM
    CustomerInvoices 
  WHERE
    CustomerId = 1
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    CustomerId,
    Year,
    Total,
    LEAD ( Total, 1, 0 ) OVER (
      PARTITION BY CustomerId 
      ORDER BY Year 
    ) NextYearTotal 
  FROM
    CustomerInvoices
  ;

