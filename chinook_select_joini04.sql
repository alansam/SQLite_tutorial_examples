
SELECT
    t.name    AS 'Track Name',
    a.title   AS 'Album Title',
    t.albumid AS 'ID'
  FROM
    tracks AS t
    INNER JOIN albums AS a USING (albumid)
  WHERE
    albumid = 1
  ;

