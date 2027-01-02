
-- import invoices tracks data
.read tut_table_tracks.sql

SELECT 'Function aggregate' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. aggregate .';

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

