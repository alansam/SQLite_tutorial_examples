
SELECT
    ar.ArtistId AS 'Artist ID',
    al.AlbumId  AS 'Album ID',
    ar.Name     AS 'Artist Name',
    al.Title    AS 'Album Title'
  FROM
      artists AS ar
    LEFT JOIN
      albums  AS al
      ON ar.ArtistId = al.ArtistId
  WHERE
    al.AlbumId IS NOT NULL
  LIMIT 28
  ;

