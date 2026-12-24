
SELECT
    CustomerId,
    FirstName,
    LastName
  FROM
    customers
INTERSECT
SELECT
    CustomerId,
    FirstName,
    LastName
  FROM
    invoices
    INNER JOIN customers USING (CustomerId)
  ORDER BY
    CustomerId
  ;

