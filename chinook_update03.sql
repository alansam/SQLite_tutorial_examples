
SELECT
    employeeid,
    firstname,
    lastname,
    email
  FROM
    employees
  ;

UPDATE employees
  SET
    email = LOWER(
      firstname || '.' || lastname || '@chinookcorp.com'
    )
  ;

SELECT
    employeeid,
    firstname,
    lastname,
    email
  FROM
    employees
  ;

