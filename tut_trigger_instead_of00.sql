
SELECT 'Triggers : INSTEAD OF' AS 'Title';

-- To create test database for this example:
--  sqlite3 chinook.db
--  .mode csv
--  .once tut_artists.csv
--  SELECT ArtistId, Name FROM artists;
--  .once tut_albums.csv
--  SELECT AlbumId, Title, ArtistId FROM albums;
-- .exit

-- sqlite3
-- .read tut_trigger_instead_of00.sql
-- ...
-- .exit

-- create sample data tables
CREATE TABLE "artists" (
    [ArtistId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [Name] NVARCHAR(120)
  );

CREATE TABLE "albums" (
    [AlbumId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [Title] NVARCHAR(160)  NOT NULL,
    [ArtistId] INTEGER  NOT NULL,
    FOREIGN KEY ([ArtistId]) REFERENCES "artists" ([ArtistId])
      ON DELETE NO ACTION ON UPDATE NO ACTION
  );

-- load sample data
.import --csv tut_artists.csv artists

.import --csv tut_albums.csv albums

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Sample Data .';

SELECT * FROM artists LIMIT 20;

SELECT * FROM albums LIMIT 20;

.schema

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

CREATE VIEW AlbumArtists (
    AlbumTitle, 
    ArtistName
  ) AS 
    SELECT 
      Title, 
      Name
    FROM 
      Albums
    INNER JOIN Artists USING (ArtistId);

SELECT * FROM AlbumArtists
  GROUP BY ArtistName
  LIMIT 20;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. GRONK! .';

INSERT INTO AlbumArtists (AlbumTitle, ArtistName)
  VALUES ('Who Do You Trust?', 'Papa Roach');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

CREATE TRIGGER insert_artist_album_trg
  INSTEAD OF INSERT ON AlbumArtists
  BEGIN
    -- insert the new artist first
    INSERT INTO Artists (Name)
      VALUES (NEW.ArtistName);
                    
    -- use the artist id to insert a new album
    INSERT INTO Albums (Title, ArtistId)
      VALUES (NEW.AlbumTitle, last_insert_rowid());
  END;

INSERT INTO AlbumArtists (AlbumTitle, ArtistName)
  VALUES ('Who Do You Trust?', 'Papa Roach');

SELECT * FROM Artists
--WHERE Name LIKE 'P%'
  ORDER BY ArtistId DESC
  LIMIT 20;

SELECT * FROM Albums
--WHERE Title LIKE 'W%'
  ORDER BY AlbumId DESC
  LIMIT 20;

SELECT * FROM AlbumArtists
  WHERE ArtistName LIKE 'P%'
  GROUP BY ArtistName
  LIMIT 20;

