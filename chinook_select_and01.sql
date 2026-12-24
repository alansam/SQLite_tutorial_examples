
SELECT
    BillingAddress,
    BillingCity,
    Total
  FROM
    invoices
  WHERE
      Total > 5
    AND
      (
          BillingCity = 'New York'
        OR
          BillingCity = 'Chicago'
      )
  ORDER BY
    Total
  ;

