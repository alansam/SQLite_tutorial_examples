
DELETE
  FROM
    artists_backup
  WHERE
    name LIKE '%Santana%'
  ;

SELECT
    artistid,
    name
  FROM
    artists_backup
  LIMIT 15 OFFSET 55;
  ;

