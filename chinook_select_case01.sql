
SELECT
    customerid,
    firstname,
    lastname,
    country,
    CASE country 
      WHEN 'USA' 
        THEN 'Domestic' 
      ELSE 'Foreign' 
    END AS CustomerGroup
  FROM 
    customers
  ORDER BY 
    LastName,
    FirstName
  ;

