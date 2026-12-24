
SELECT
    TrackId,
    Name,
    MediaTypeId
  FROM
    Tracks
  WHERE
    MediaTypeId = 1 OR MediaTypeId = 2
  ORDER BY
    Name ASC
  LIMIT 30
  ;

