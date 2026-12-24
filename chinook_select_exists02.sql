
SELECT
    *
  FROM
    Artists a
  WHERE
    NOT EXISTS (
      SELECT
          1
        FROM
          Albums
        WHERE
          ArtistId = a.ArtistId
    )
  ORDER BY
    Name
  ;

