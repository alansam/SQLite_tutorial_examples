
SELECT
    trackid,
    name,
    genreid
  FROM
    tracks
  WHERE
    genreid NOT IN (1, 2, 3)
  LIMIT 20
  ;

