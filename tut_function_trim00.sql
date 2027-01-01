
-- import artists table data
.read tut_table_artists.sql

SELECT 'Function TRIM' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. TRIM .';

SELECT
    'trim(''   SQLite trim   '')' input,
    trim('   SQLite trim   ') result;

SELECT
    'trim(''400USD'', ''USD'')' input,
    trim('400USD', 'USD') amount;

SELECT
    'trim(''$400'', ''$'')' input,
    trim('$400', '$') amount;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. TRIM .';

UPDATE artists
  SET Name = trim(Name);

SELECT name
  FROM artists
  LIMIT 20;

