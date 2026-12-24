
SELECT
    Name,
    Composer
  FROM
    tracks
  WHERE
    Composer IS NULL
  ORDER BY
    Name
  LIMIT 20
  ;

