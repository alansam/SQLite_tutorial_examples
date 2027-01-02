
-- import albums table data
.read tut_table_albums.sql

SELECT 'Function RANDOM' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. RANDOM .';

SELECT random();

SELECT
    title 
  FROM albums
  ORDER BY random() 
  LIMIT 5;

