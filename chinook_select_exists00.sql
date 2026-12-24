
SELECT
    CustomerId,
    FirstName,
    LastName,
    Company
  FROM
    Customers c
  WHERE
    EXISTS (
      SELECT 
          1 
        FROM 
          Invoices
        WHERE 
          CustomerId = c.CustomerId
    )
  ORDER BY
    FirstName,
    LastName
  ; 

