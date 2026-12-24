
SELECT
    albumid,
    title,
    (
      SELECT
          count(trackid) 
        FROM
          tracks
        WHERE
          tracks.AlbumId = albums.AlbumId
    )
    tracks_count
  FROM
    albums
  ORDER BY
    tracks_count DESC
  LIMIT 25
  ;

