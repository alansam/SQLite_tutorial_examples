
SELECT
    name  'Track Name',
    title 'Album Title'
  FROM
    tracks
    INNER JOIN albums USING (albumid)
  LIMIT 20
  ;

