
SELECT 'CREATE VIEW' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SELECT .';

SELECT
    trackid,
    tracks.name,
    albums.Title      AS album,
    media_types.Name  AS media,
    genres.Name       AS genres
  FROM
    tracks
    INNER JOIN albums       ON Albums.AlbumId = tracks.AlbumId
    INNER JOIN media_types  ON media_types.MediaTypeId = tracks.MediaTypeId
    INNER JOIN genres       ON genres.GenreId = tracks.GenreId
  LIMIT 20
    ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. VIEW .';

DROP VIEW IF EXISTS v_tracks;

CREATE VIEW if NOT EXISTS v_tracks 
  AS 
  SELECT
    trackid,
    tracks.name,
    albums.Title      AS album,
    media_types.Name  AS media,
    genres.Name       AS genres
  FROM
    tracks
    INNER JOIN albums       ON Albums.AlbumId = tracks.AlbumId
    INNER JOIN media_types  ON media_types.MediaTypeId = tracks.MediaTypeId
    INNER JOIN genres       ON genres.GenreId = tracks.GenreId
    ;

SELECT * FROM v_tracks
  LIMIT 20;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. VIEW Custom .';

DROP VIEW IF EXISTS v_albums;

CREATE VIEW IF NOT EXISTS v_albums (AlbumTitle, Minutes) AS
  SELECT
    albums.title AlbumTitle,
    SUM(milliseconds) / 60000
  FROM
    tracks
    INNER JOIN albums USING (AlbumId)
  GROUP BY
    AlbumTitle;

SELECT * FROM v_albums
  LIMIT 20;

