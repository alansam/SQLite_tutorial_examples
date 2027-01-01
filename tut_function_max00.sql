
-- import tracks table data
.read tut_table_tracks.sql

SELECT 'Function MAX' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MAX .';

SELECT MAX(bytes) FROM tracks;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MAX "subquery" .';

SELECT
    TrackId,
    Name,
    Bytes
  FROM
    tracks
  WHERE
    Bytes = (
      SELECT
        MAX(Bytes)
      FROM
        tracks
    )
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MAX "group by" .';

SELECT
    AlbumId,
    MAX(bytes)
  FROM
    tracks
  GROUP BY
    AlbumId
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MAX "having" .';

SELECT
    albumid,
    max(bytes)
  FROM
    tracks
  GROUP BY
    albumid
  HAVING MAX(bytes) > 6000000
  ;

