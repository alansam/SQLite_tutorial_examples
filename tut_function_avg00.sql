
-- import tracks table data
.read tut_table_tracks.sql

-- import albums table data
.read tut_table_albums.sql

SELECT 'Function AVG' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG .';

CREATE TABLE avg_tests (val);

INSERT INTO avg_tests (val)
  VALUES
    (1),
    (2),
    (10.1),
    (20.5),
    ('8'),
    ('B'),
    (NULL),
    (x'0010'),
    (x'0011');

SELECT
    rowid,
    val
  FROM
    avg_tests;

SELECT
    avg(val)
  FROM
    avg_tests
  WHERE
    rowid < 5;

SELECT
    avg(val)
  FROM
    avg_tests;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG DISTINCT .';

INSERT INTO avg_tests (val)
  VALUES (10.1);

SELECT
    rowid,
    val
  FROM
    avg_tests;

SELECT
    avg(val)
  FROM
    avg_tests;

SELECT
    avg(DISTINCT val)
  FROM
    avg_tests;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG .';

SELECT
    avg(milliseconds)
  FROM
    tracks;

SELECT
    albumid,
    avg(milliseconds)
  FROM
    tracks
  GROUP BY
    albumid
  LIMIT 20
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG JOIN .';

SELECT
    tracks.AlbumId,
    Title,
    round(avg(Milliseconds), 2) avg_length
  FROM
    tracks
  INNER JOIN albums ON albums.AlbumId = tracks.albumid
  WHERE tracks.AlbumId BETWEEN 200 AND 220
  GROUP BY
    tracks.albumid;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG HAVING .';

SELECT
    tracks.albumid,
    title,
    round(avg(milliseconds),2)  avg_leng
  FROM
    tracks
  INNER JOIN albums ON albums.AlbumId = tracks.albumid
  GROUP BY
    tracks.albumid
  HAVING
    avg_leng BETWEEN 100000 AND 200000;

