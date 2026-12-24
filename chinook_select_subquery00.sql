
SELECT
    trackid,
    name,
    albumid
  FROM
    tracks
  WHERE
    albumid = (
      SELECT
          albumid
        FROM
          albums
        WHERE
          title = 'Let There Be Rock'
    )
  ;

