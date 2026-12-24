
SELECT
    InvoiceId,
    BillingAddress,
    date(InvoiceDate) InvoiceDate,
    Total
  FROM
    invoices
  WHERE
    InvoiceDate NOT BETWEEN '2009-01-03' AND '2013-12-01'
  ORDER BY
    InvoiceDate
  ;

