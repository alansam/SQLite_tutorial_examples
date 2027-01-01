
-- import tracks table data
.read tut_table_tracks.sql

-- window function LAST_VALUE
SELECT 'Function LAST_VALUE' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. LAST_VALUE .';

SELECT
    Name,
    printf ('%.f minutes', Milliseconds / 1000 / 60) AS Length,
    LAST_VALUE (Name) OVER (
      ORDER BY
      Milliseconds
      RANGE
        BETWEEN UNBOUNDED PRECEDING
        AND     UNBOUNDED FOLLOWING
    ) AS LongestTrack
  FROM
    tracks
  WHERE
    AlbumId = 4
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    AlbumId,
    Name,
    printf ('%.f minutes', Milliseconds / 1000 / 60) AS Length,
    LAST_VALUE (Name) OVER (
      PARTITION BY AlbumId
      ORDER BY Milliseconds DESC 
        RANGE BETWEEN UNBOUNDED PRECEDING
              AND     UNBOUNDED FOLLOWING
    ) AS ShortestTrack
  FROM
    tracks
  LIMIT 50
  ;

