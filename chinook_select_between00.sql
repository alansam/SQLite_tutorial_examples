
SELECT
    InvoiceId,
    BillingAddress,
    Total
  FROM
    invoices
  WHERE
    Total BETWEEN 14.91 AND 18.86    
  ORDER BY
    Total
  ; 

