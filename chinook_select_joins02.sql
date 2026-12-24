
SELECT DISTINCT
    e1.city,
    e1.firstName || ' ' || e1.lastname AS fullname
  FROM
    employees e1
    INNER JOIN employees e2 ON e2.city = e1.city 
      AND (e1.firstname <> e2.firstname AND e1.lastname <> e2.lastname)
  ORDER BY
    e1.city
  ;

