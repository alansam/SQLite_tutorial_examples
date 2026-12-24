
SELECT
    InvoiceId,
    BillingAddress,
    Total
  FROM
    invoices
  WHERE
    Total NOT BETWEEN 1 and 20
  ORDER BY
    Total
  ;    

