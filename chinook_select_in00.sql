
SELECT
    TrackId,
    Name,
    Mediatypeid
  FROM
    Tracks
  WHERE
    MediaTypeId IN (1, 2)
  ORDER BY
    Name ASC
  LIMIT 30
  ;

