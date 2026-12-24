
SELECT
    LastName,
    ReportsTo
  FROM
    employees
  ORDER BY
    LastName NULLS FIRST
  LIMIT 8
  ;

