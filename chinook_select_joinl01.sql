
SELECT
    artists.ArtistId,
    AlbumId
  FROM
    artists
  LEFT JOIN albums ON
    albums.ArtistId = artists.ArtistId
  WHERE
    AlbumId IS NULL
  ;

