
-- import albums table data
.read tut_table_albums.sql

SELECT 'Function UPPER' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. UPPER .';

SELECT
    'upper(''sqlite upper'')' input,
    upper('sqlite upper') result;

SELECT
    Title,
    UPPER(Title)
  FROM
    albums
  ORDER BY
    Title
  LIMIT 20
  ;

