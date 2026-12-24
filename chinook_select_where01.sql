
SELECT
    name,
    milliseconds,
    bytes,
    albumid
  FROM
    tracks
  WHERE
      albumid = 1
    AND
      milliseconds > 250000
  ;

