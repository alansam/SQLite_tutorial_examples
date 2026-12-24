
SELECT
    trackid,
    name,
    bytes
  FROM
    tracks
  ORDER BY
    bytes
  LIMIT 1 OFFSET 2
  ;

