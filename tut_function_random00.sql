
SELECT 'Function RANDOM' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. RANDOM .';

SELECT random();

CREATE TABLE "albums" (
    [AlbumId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [Title] NVARCHAR(160)  NOT NULL,
    [ArtistId] INTEGER  NOT NULL,
    FOREIGN KEY ([ArtistId]) REFERENCES "artists" ([ArtistId])
      ON DELETE NO ACTION ON UPDATE NO ACTION
  );

-- load sample data
.import --csv tut_albums.csv albums

SELECT title 
  FROM albums
  ORDER BY random() 
  LIMIT 5;

