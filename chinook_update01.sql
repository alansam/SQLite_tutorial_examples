
SELECT
    employeeid,
    firstname,
    lastname,
    state,
    city,
    PostalCode
  FROM
    employees
  ;

UPDATE
    employees
  SET
    city = 'Toronto',
    state = 'ON',
    postalcode = 'M5P 2N7'
  WHERE
    employeeid = 4
  ;

SELECT
    employeeid,
    firstname,
    lastname,
    state,
    city,
    PostalCode
  FROM
    employees
  WHERE
    employeeid = 4
  ;

