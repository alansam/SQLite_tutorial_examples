
-- import albums table data
.read tut_table_albums.sql

SELECT 'Function LENGTH' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. LENGTH .';

SELECT
    'length(''SQLite'')' input,
    length('SQLite') length;

SELECT
    'length(''Äpfel'')' input,
    length('Äpfel') length;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    title,
    length (title) 
  FROM
    albums
  ORDER BY
    length (title) DESC;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    title,
    length(title) AS title_length
  FROM
    albums
  WHERE
    length(title) = 10;

