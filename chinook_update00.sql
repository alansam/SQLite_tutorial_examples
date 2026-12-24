
SELECT
    employeeid,
    firstname,
    lastname,
    title,
    email
  FROM
    employees
  ;

UPDATE
    employees
  SET
    lastname = 'Smith'
  WHERE
    employeeid = 3
  ;

SELECT
    employeeid,
    firstname,
    lastname,
    title,
    email
  FROM
    employees
  WHERE
    employeeid = 3
  ;

