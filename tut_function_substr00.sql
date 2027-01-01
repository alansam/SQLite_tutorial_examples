
-- import tracks table data
.read tut_table_tracks.sql

SELECT 'Function SUBSTR' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SUBSTR .';

SELECT
    'substr (''SQLite substr'', 1, 6)' input,
    substr ('SQLite substr', 1, 6) reult;

SELECT
    'substr (''SQLite substr'', - 6, 6)' input,
    substr ('SQLite substr', - 6, 6) result;

SELECT
    'substr(''SQLite substr'', 7, -6)' input,
    substr('SQLite substr', 7, -6) result;

SELECT
    'substr(''SQLite substr'', 8)' input,

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';
    substr('SQLite substr', 8) result;

SELECT
    Name
  FROM
    tracks
  ORDER BY
    LENGTH(name) DESC
  LIMIT 20
  ;

SELECT
    CASE
      WHEN LENGTH(Name) > 20 THEN substr(Name, 1, 20) || '...'
      ELSE Name
    END ShortName
  FROM
    tracks
  ORDER BY
    LENGTH(name) DESC
  LIMIT 20
  ;

