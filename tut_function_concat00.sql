
-- import employees table data
.read tut_table_employees.sql

SELECT 'Function CONCAT' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. CONCAT .';

SELECT
    'concat(''SQLite'', '' Concat'')' input,
    concat('SQLite', ' Concat') result;

SELECT
    'concat(''SQLite'', '' '', ''Concat'')' input,
    concat('SQLite', ' ', 'Concat') result;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    concat(FirstName, ' ', LastName) FullName
  FROM
    Employees
  ORDER BY
    FullName;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. || Operator .';

SELECT
    '''SQLite '' || ''concat''' input,
    'SQLite ' || 'concat' result;

SELECT
    '''SQLite'' || '' '' || ''concat''' input,
    'SQLite' || ' ' || 'concat' result;

SELECT
    FirstName || ' ' || LastName AS FullName
  FROM
    Employees
  ORDER BY
    FullName;

