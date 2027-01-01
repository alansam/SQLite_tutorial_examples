
-- import tracks table data
.read tut_table_tracks.sql

-- import albums table data
.read tut_table_albums.sql

SELECT 'Function SUM' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SUM .';

SELECT
   SUM(milliseconds)
 FROM
    tracks;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SUM "group by" .';

SELECT
    AlbumId,
    SUM(milliseconds)
  FROM
    tracks
  GROUP BY
    AlbumId
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SUM "join" .';

SELECT
    tracks.albumid,
    title, 
    SUM(milliseconds)
  FROM
    tracks
  INNER JOIN albums ON albums.albumid = tracks.albumid
  GROUP BY
    tracks.albumid, 
    title
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SUM "having" .';

SELECT
    tracks.albumid AlbumId,
    Title,
    SUM(milliseconds)
  FROM
    tracks
  INNER JOIN albums ON albums.albumid= tracks.albumid
  GROUP BY
    tracks.albumid, 
    title
  HAVING
    SUM(milliseconds) > 1000000
  ;

