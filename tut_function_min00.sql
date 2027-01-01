
-- import tracks table data
.read tut_table_tracks.sql

SELECT 'Function MIN' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MIN .';

SELECT
    min(Milliseconds)
  FROM
    tracks;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MIN "subquery" .';

SELECT
    trackid,
    name,
    milliseconds
  FROM
    tracks
  WHERE
    milliseconds = (
      SELECT
        min(Milliseconds)
      FROM
        tracks
    );

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MIN "group by" .';

SELECT
    albumid,
    min(milliseconds)
  FROM
    tracks
  GROUP BY
    albumid
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MIN "having" .';

SELECT
    albumid,
    min(milliseconds)
  FROM
    tracks
  GROUP BY
    albumid
  HAVING
    MIN(milliseconds) < 10000
  ;

