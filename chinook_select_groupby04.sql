

SELECT
    albumid,
    COUNT(trackid)
  FROM
    tracks
  GROUP BY
    albumid
  HAVING
    COUNT(trackid) > 1
  ORDER BY
    COUNT(trackid) DESC
  ;

