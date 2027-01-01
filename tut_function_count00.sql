
-- import albums table data
.read tut_table_albums.sql

-- import tracks table data
.read tut_table_tracks.sql

-- import employees table data
.read tut_table_employees.sql

SELECT 'Function COUNT' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. COUNT .';

CREATE TABLE t1 (c INTEGER);

INSERT INTO t1 (c)
  VALUES (1),
         (2),
         (3),
         (null),
         (3)
  ;

SELECT rowid, c FROM t1;

SELECT COUNT(*) FROM t1;

SELECT COUNT(DISTINCT c) FROM t1;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. COUNT tracks .';

SELECT count(*)
  FROM tracks;

SELECT COUNT(*)
  FROM tracks
  WHERE albumid = 10;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. COUNT group by .';

SELECT
    albumid,
    COUNT(*)
  FROM
    tracks
  GROUP BY
    albumid;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. COUNT having .';

SELECT
    albumid,
    COUNT(*)
  FROM
    tracks
  GROUP BY
    albumid
  HAVING COUNT(*) > 25
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. COUNT join .';

SELECT
    tracks.albumid, 
    title, 
    COUNT(*)
  FROM
    tracks
  INNER JOIN albums ON
    albums.albumid = tracks.albumid
  GROUP BY
    tracks.albumid
  HAVING
    COUNT(*) > 25
  ORDER BY
    COUNT(*) DESC;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    employeeid,
    lastname,
    firstname,
    title
  FROM
    employees;

SELECT COUNT(title)
  FROM employees;

SELECT COUNT(DISTINCT title)
  FROM employees;

