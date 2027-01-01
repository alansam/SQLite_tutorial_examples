
SELECT 'Function AVG' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG .';

CREATE TABLE avg_tests (val);

INSERT INTO avg_tests (val)
  VALUES
    (1),
    (2),
    (10.1),
    (20.5),
    ('8'),
    ('B'),
    (NULL),
    (x'0010'),
    (x'0011');

SELECT
    rowid,
    val
  FROM
    avg_tests;

SELECT
    avg(val)
  FROM
    avg_tests
  WHERE
    rowid < 5;

SELECT
    avg(val)
  FROM
    avg_tests;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG DISTINCT .';

INSERT INTO avg_tests (val)
  VALUES (10.1);

SELECT
    rowid,
    val
  FROM
    avg_tests;

SELECT
    avg(val)
  FROM
    avg_tests;

SELECT
    avg(DISTINCT val)
  FROM
    avg_tests;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG .';

CREATE TABLE "tracks" (
    [TrackId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [Name] NVARCHAR(200)  NOT NULL,
    [AlbumId] INTEGER,
    [MediaTypeId] INTEGER  NOT NULL,
    [GenreId] INTEGER,
    [Composer] NVARCHAR(220),
    [Milliseconds] INTEGER  NOT NULL,
    [Bytes] INTEGER,
    [UnitPrice] NUMERIC(10,2)  NOT NULL,
  FOREIGN KEY ([AlbumId]) REFERENCES "albums" ([AlbumId])
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  FOREIGN KEY ([GenreId]) REFERENCES "genres" ([GenreId])
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  FOREIGN KEY ([MediaTypeId]) REFERENCES "media_types" ([MediaTypeId])
    ON DELETE NO ACTION ON UPDATE NO ACTION
  );
CREATE INDEX [IFK_TrackAlbumId] ON "tracks" ([AlbumId]);
CREATE INDEX [IFK_TrackGenreId] ON "tracks" ([GenreId]);

CREATE TABLE "albums" (
    [AlbumId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [Title] NVARCHAR(160)  NOT NULL,
    [ArtistId] INTEGER  NOT NULL,
    FOREIGN KEY ([ArtistId]) REFERENCES "artists" ([ArtistId])
      ON DELETE NO ACTION ON UPDATE NO ACTION
  );
CREATE INDEX [IFK_AlbumArtistId] ON "albums" ([ArtistId]);

.import --csv tut_tracks.csv tracks

.import --csv tut_albums.csv albums

SELECT
    avg(milliseconds)
  FROM
    tracks;

SELECT
    albumid,
    avg(milliseconds)
  FROM
    tracks
  GROUP BY
    albumid
  LIMIT 20
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG JOIN .';

SELECT
    tracks.AlbumId,
    Title,
    round(avg(Milliseconds), 2) avg_length
  FROM
    tracks
  INNER JOIN albums ON albums.AlbumId = tracks.albumid
  WHERE tracks.AlbumId BETWEEN 200 AND 220
  GROUP BY
    tracks.albumid;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG HAVING .';

SELECT
    tracks.albumid,
    title,
    round(avg(milliseconds),2)  avg_leng
  FROM
    tracks
  INNER JOIN albums ON albums.AlbumId = tracks.albumid
  GROUP BY
    tracks.albumid
  HAVING
    avg_leng BETWEEN 100000 AND 200000;

