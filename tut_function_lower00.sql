
-- import employees table data
.read tut_table_employees.sql

SELECT 'Function LOWER' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. LOWER .';

SELECT
    'lower(''SQLite LOWER'')' input,
    lower('SQLite LOWER') result;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    lastname,
    firstname,
    lower(email)
  FROM
    employees;

