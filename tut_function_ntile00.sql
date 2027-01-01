
-- import tracks table data
.read tut_table_tracks.sql

-- window function NTILE
SELECT 'Function NTILE' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. NTILE .';

SELECT
    Name,
    Milliseconds,
    NTILE (4) OVER (
      ORDER BY
        Milliseconds
    ) LengthBucket
  FROM
    tracks
  WHERE
    AlbumId = 1
--LIMIT 50
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    AlbumId,
    Name,
    Milliseconds,
    NTILE (3) OVER (
      PARTITION BY
        AlbumId
      ORDER BY
        Bytes
    ) SizeBucket
  FROM
    tracks
  LIMIT 50
  ;

