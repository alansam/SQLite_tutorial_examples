
SELECT
    name,
    milliseconds,
    albumid
  FROM
    tracks
  ORDER BY
    albumid ASC,
    milliseconds DESC
  LIMIT 8
  ;

