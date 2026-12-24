
SELECT
    name  'Track Name',
    title 'Album Title'
  FROM
    tracks
    INNER JOIN albums
      ON albums.albumid = tracks.albumid
  LIMIT 20
  ;

