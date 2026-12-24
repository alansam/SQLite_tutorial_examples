
SELECT
    customerid,
    firstname,
    lastname
  FROM
    customers
  WHERE
    supportrepid IN (
      SELECT
        employeeid
      FROM
        employees
      WHERE
        country = 'Canada'
    )
  ;

