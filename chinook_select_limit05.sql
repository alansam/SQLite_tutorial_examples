
SELECT
    trackid,
    name,
    milliseconds
  FROM
    tracks
  ORDER BY
    milliseconds DESC
  LIMIT 1 OFFSET 1
  ;

