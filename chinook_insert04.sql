
.schema artists

CREATE TABLE artists_backup (
    ArtistId  INTEGER PRIMARY KEY AUTOINCREMENT,
    Name      NVARCHAR
  );

.schema artists_backup

SELECT
    count(ArtistId) AS ': artists'
  FROM artists;

INSERT INTO artists_backup 
  SELECT
    ArtistId, Name
  FROM
    artists;

SELECT
    count(ArtistId) AS ': artists_backup'
  FROM artists_backup;

SELECT
    *
  FROM
    artists_backup
  ORDER BY
    ArtistId ASC
  LIMIT 15
  ;

SELECT
    *
  FROM
    artists_backup
  ORDER BY
    ArtistId DESC
  LIMIT 15
  ;

