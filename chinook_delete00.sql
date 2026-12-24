
-- create artists backup table
CREATE TABLE artists_backup (
   artistid INTEGER PRIMARY KEY AUTOINCREMENT,
   name     NVARCHAR
  )
  ;

-- populate data from the artists table
INSERT
  INTO
    artists_backup 
  SELECT
    artistid,
    name
  FROM
    artists
  ;

SELECT
    artistid,
    name
  FROM
    artists_backup
  ;

