
SELECT
    tracks.albumid,
    title,
    COUNT(trackid)
  FROM
    tracks
    INNER JOIN albums ON albums.albumid = tracks.albumid
  GROUP BY
    tracks.albumid
  HAVING
    COUNT(trackid) > 15
  ;

