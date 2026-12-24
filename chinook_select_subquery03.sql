
SELECT
    albumid,
    title
  FROM
    albums
  WHERE
    10000000 > (
      SELECT
          sum(bytes)
        FROM
          tracks
        WHERE
          tracks.AlbumId = albums.AlbumId
    )
  ORDER BY
    title
  ;

