
SELECT
    TrackId, 
    Name, 
    AlbumId
  FROM
    Tracks
  WHERE
    AlbumId IN (
      SELECT
        AlbumId
      FROM
        Albums
      WHERE
        ArtistId = 12
    )
  ;

