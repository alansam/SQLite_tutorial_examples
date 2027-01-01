
-- import tracks table data
.read tut_table_tracks.sql

-- import alnums table data
.read tut_table_albums.sql

SELECT 'Function GROUP_CONCAT' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. GROUP_CONCAT .';

CREATE TABLE t (
    id INTEGER PRIMARY KEY,
    val TEXT
  );

INSERT INTO t (val)
  VALUES  ('A'),
          ('B'),
          (NULL),
          ('C');

SELECT 
    id,
    val
  FROM
    t;

SELECT
    GROUP_CONCAT(val)
  FROM
    t;

SELECT
    GROUP_CONCAT(val, ';')
  FROM
    t;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. GROUP_CONCAT .';

SELECT
    Title,
    GROUP_CONCAT(name, ';') track_list
  FROM
    tracks t
  INNER JOIN albums a ON a.AlbumId = t.AlbumId
  GROUP BY
    Title
  ORDER BY
    Title
  ;

