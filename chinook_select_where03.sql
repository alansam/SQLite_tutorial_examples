
SELECT
    name,
    albumid,
    mediatypeid
  FROM
    tracks
  WHERE
    mediatypeid IN (2, 3)
  ;

