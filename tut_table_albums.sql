
SELECT 'Define albums' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. albums .';

CREATE TABLE "albums" (
    [AlbumId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [Title] NVARCHAR(160)  NOT NULL,
    [ArtistId] INTEGER  NOT NULL,
    FOREIGN KEY ([ArtistId]) REFERENCES "artists" ([ArtistId])
      ON DELETE NO ACTION ON UPDATE NO ACTION
  );
CREATE INDEX [IFK_AlbumArtistId] ON "albums" ([ArtistId]);

.import --csv work/tut_albums.csv albums

.schema albums

SELECT count(*) 'linecount' FROM albums;

