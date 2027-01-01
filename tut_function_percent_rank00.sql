
-- import tracks table data
.read tut_table_tracks.sql

-- window function PERCENT_RANK
SELECT 'Function PERCENT_RANK' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. PERCENT_RANK .';

SELECT
    Name,
    Milliseconds,
    round(
      PERCENT_RANK() OVER( 
        ORDER BY Milliseconds 
    ), 6) LengthPercentRank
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
    Bytes,
    printf (
      '%.2f',
      PERCENT_RANK() OVER (
        PARTITION BY
          AlbumId
        ORDER BY
          Bytes
      )
    ) SizePercentRank
  FROM
    tracks
  LIMIT 50
  ;

