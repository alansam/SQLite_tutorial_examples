
SELECT
    name,
    albumid,
    composer
  FROM
    tracks
  WHERE
    composer LIKE '%Smith%'
  ORDER BY
    albumid
  ;

