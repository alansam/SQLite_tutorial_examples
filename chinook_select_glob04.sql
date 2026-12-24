
SELECT
    trackid,
    name
  FROM
    tracks
  WHERE
    name GLOB '*[^1-9]*'
  limit 20
  ;

