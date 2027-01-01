
-- import tracks table data
.read tut_table_tracks.sql

-- window function FIRST_VALUE
SELECT 'Function FIRST_VALUE' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. FIRST_VALUE .';

SELECT
    Name,
    printf('%,11d', Bytes) Size,
    FIRST_VALUE(Name) OVER (
      ORDER BY Bytes
    ) AS SmallestTrack
  FROM
    tracks 
  WHERE
    AlbumId = 1
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    AlbumId,
    Name,
    printf('%,11d', Bytes) Size,
    FIRST_VALUE(Name) OVER (
      PARTITION BY AlbumId
      ORDER BY Bytes DESC
    ) AS LargestTrack
  FROM
    tracks
  LIMIT 50
  ;

