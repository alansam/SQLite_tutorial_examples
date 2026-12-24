
SELECT
    BillingAddress,
    BillingCity,
    Total
  FROM
    invoices
  WHERE
    (
        BillingCity = 'New York'
      OR
        BillingCity = 'Chicago'
    )
    AND
      Total > 10
  ORDER BY
      Total
  ;

