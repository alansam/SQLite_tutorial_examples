
SELECT
    customerid,
    firstname,
    lastname,
  CASE country 
    WHEN 'USA' 
      THEN 'Domestic' 
    ELSE 'Foreign' 
  END CustomerGroup
  FROM 
    customers
  ORDER BY 
    LastName,
    FirstName
  ;

