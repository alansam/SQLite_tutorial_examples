
-- To remove all rows in the artists_backup table
-- omit the WHERE claused
DELETE
  FROM
    artists_backup
  ;

SELECT
    artistid,
    name
  FROM
    artists_backup
  ;

