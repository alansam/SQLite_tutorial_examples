
SELECT
    albumid,
    COUNT(trackid)
  FROM
    tracks
  GROUP BY
    albumid
  HAVING 
    COUNT(albumid) BETWEEN 18 AND 20
  ORDER BY
    albumid
  ;

