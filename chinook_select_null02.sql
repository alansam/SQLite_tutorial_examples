
SELECT
    Name,
    Composer
  FROM
    tracks
  WHERE
    Composer IS NOT NULL
  ORDER BY
    Name
  LIMIT 20
  ;

