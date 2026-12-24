
SELECT
    LastName,
    ReportsTo
  FROM
    employees
  ORDER BY
    ReportsTo NULLS LAST
  LIMIT 8
  ;

