
SELECT
    BillingAddress,
    BillingCity,
    Total
  FROM
    invoices
  WHERE
      BillingCity = 'New York'
    OR
      BillingCity = 'Chicago'
  ORDER BY 
    BillingCity
  ;

