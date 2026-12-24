
DELETE
  FROM
    artists_backup
  WHERE
    artistid = 1
  ;

SELECT
    artistid,
    name
  FROM
    artists_backup
  LIMIT 5;
  ;

