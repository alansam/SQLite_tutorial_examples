
SELECT
    name,
    substr(name, 1, 1) initial
  FROM
    artists
  WHERE
    initial BETWEEN 'X' AND 'Z'
  ORDER BY
    name
  ;

