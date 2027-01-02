
SELECT 'Define artists' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. artists .';

CREATE TABLE "artists" (
    [ArtistId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [Name] NVARCHAR(120)
  );

.import --csv work/tut_artists.csv artists

.schema artists

SELECT count(*) 'linecount' FROM artists;

