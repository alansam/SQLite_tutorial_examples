-- SQLITE_ENABLE_UPDATE_DELETE_LIMIT
-- @see https://www.sqlite.org/compile.html#enable_update_delete_limit

-- This option enables an optional ORDER BY and LIMIT clause
-- on UPDATE and DELETE statements.

-- If this option is defined, then it must also be defined
-- when using the Lemon parser generator tool to generate a
-- parse.c file. Because of this, this option may only be
-- used when the library is built from source, not from
-- the amalgamation or from the collection of pre-packaged
-- C files provided for non-Unix like platforms on the website.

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
  ORDER BY
    firstname
  LIMIT
    1
  ;

SELECT
    employeeid,
    firstname,
    lastname,
    email
  FROM
    employees
  ;

