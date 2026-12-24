-- equivalent to ..exists00.sql but substitute IN for EXISTS
SELECT
    CustomerId, 
    FirstName, 
    LastName, 
    Company
  FROM
    Customers c
  WHERE
    CustomerId IN (
      SELECT
          CustomerId
        FROM
          Invoices
    )
  ORDER BY
    FirstName, 
    LastName
  ;

