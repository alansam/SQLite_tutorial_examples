
SELECT 'Function aggregate' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. aggregate .';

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
CREATE INDEX [IFK_TrackMediaTypeId] ON "tracks" ([MediaTypeId]);

.import --csv tut_tracks.csv tracks

SELECT  count(*),
        avg(UnitPrice),
        max(UnitPrice),
        min(UnitPrice),
        sum(UnitPrice)
  FROM tracks;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. AVG .';

SELECT
    AlbumId,
    ROUND(AVG(Milliseconds) / 60000 ,0) "Average In Minutes"
  FROM
    Tracks
  GROUP BY
    AlbumId
  LIMIT 20
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. COUNT .';

SELECT
    COUNT(*)
  FROM
    tracks;

SELECT
    AlbumId,
    COUNT(TrackId) track_count
  FROM
    tracks
  GROUP BY
    AlbumId
  ORDER BY
    track_count DESC
  LIMIT 20
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SUM .';

SELECT
    AlbumId, 
    SUM(Milliseconds) / 60000 Minutes
  FROM
    tracks
  GROUP BY
    AlbumId
  LIMIT 20
  ;   

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MAX .';

SELECT
    MAX(Milliseconds) / 60000 Minutes
    FROM
        tracks;

SELECT
    TrackId,
    Name,
    Milliseconds
  FROM
    tracks
  WHERE 
    Milliseconds = (
      SELECT
        MAX(Milliseconds)
      FROM
        tracks
    )
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. MIN .';

SELECT
    TrackId,
    Name,
    Milliseconds
    FROM
      tracks
    WHERE 
      Milliseconds = (
        SELECT
          MIN(Milliseconds)
        FROM
          tracks
      )
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. GROUP_CONCAT .';

SELECT
    AlbumId,
    GROUP_CONCAT(name)
  FROM
    tracks
  WHERE   
    AlbumId = 10
  ; 

