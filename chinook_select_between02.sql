
SELECT
    InvoiceId,
    BillingAddress,
    InvoiceDate,
    Total
  FROM
    invoices
  WHERE
    InvoiceDate BETWEEN '2010-01-01' AND '2010-01-31'
  ORDER BY
    InvoiceDate
  ;    

