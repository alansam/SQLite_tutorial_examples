
-- import employees table data
.read tut_table_employees.sql

SELECT 'Function INSTR' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. INSTR .';

SELECT
    'INSTR(''SQLite Tutorial'', ''Tutorial'')' input,
    INSTR('SQLite Tutorial', 'Tutorial') position;

SELECT
    'instr(''SQLite INSTR'', ''I'')' input,
    instr('SQLite INSTR', 'I') result;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    lastname,
    firstname,
    address,
    instr(address, 'SW') position
  FROM
    employees
  WHERE
    position > 0;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. using LIKE .';

SELECT
    lastname,
    firstname,
    address
  FROM
    employees
  WHERE
    address LIKE '%SW%';

