
SELECT
    name,
    title,
    tracks.albumid
  FROM
    tracks
    INNER JOIN albums USING (albumid)
  WHERE
    albumid = 1
  ;

