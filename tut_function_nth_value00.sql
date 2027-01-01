
-- import tracks table data
.read tut_table_tracks.sql

-- window function NTH_VALUE
SELECT 'Function NTH_VALUE' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. NTH_VALUE .';

SELECT
    Name,
    Milliseconds Length,
    NTH_VALUE(name, 2) OVER (
      ORDER BY Milliseconds DESC
    ) SecondLongestTrack
  FROM
    tracks
  LIMIT 50
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    AlbumId,
    Name,
    Milliseconds Length,
    NTH_VALUE ( Name, 2 ) OVER (
      PARTITION BY AlbumId
      ORDER BY Milliseconds DESC
      RANGE
        BETWEEN UNBOUNDED PRECEDING
        AND     UNBOUNDED FOLLOWING
    ) AS SecondLongestTrack 
  FROM
    tracks
  LIMIT 50
  ;

