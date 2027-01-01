
-- import employees table data
.read tut_table_employees.sql

SELECT 'Function CONCAT_WS' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. CONCAT_WS .';

SELECT
    'CONCAT_WS ('', '', ''John'', ''Doe'')' input,
    CONCAT_WS (', ', 'John', 'Doe') name;

SELECT
    'CONCAT_WS (NULL, ''Jane'', ''Doe'')' input,
    CONCAT_WS (NULL, 'Jane', 'Doe') name;

SELECT
    '>CONCAT_WS (''...'', null, NULL)<' input,
    '>' || CONCAT_WS ('...', null, NULL) || '<' name;

SELECT
    'CONCAT_WS ('', '', ''A'', NULL, ''B'', ''C'')' input,
    CONCAT_WS (', ', 'A', NULL, 'B', 'C') alphabet;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    CONCAT_WS (' ', FirstName, LastName) AS FullName
  FROM
    employees;

