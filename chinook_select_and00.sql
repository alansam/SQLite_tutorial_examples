
SELECT
    BillingAddress,
    BillingCity,
    Total
  FROM
    invoices
  WHERE
      BillingCity = 'New York'
    AND
      Total > 5
  ORDER BY
      Total
  ;

