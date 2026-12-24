
SELECT
    tracks.AlbumId,
    title,
    SUM(Milliseconds) AS length
  FROM
    tracks
    INNER JOIN albums ON albums.AlbumId = tracks.AlbumId
  GROUP BY
    tracks.AlbumId 
  HAVING
    length > 60000000
  ;

