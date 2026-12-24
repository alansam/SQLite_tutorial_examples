
SELECT
    STRFTIME('%Y', InvoiceDate) InvoiceYear, 
    COUNT(InvoiceId)            InvoiceCount
  FROM
    invoices
  GROUP BY
    STRFTIME('%Y', InvoiceDate)
  ORDER BY
    InvoiceYear
  ;

