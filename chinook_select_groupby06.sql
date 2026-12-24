
SELECT
    tracks.albumid              AS 'Album ID',
    title                       AS 'Title',
    min(milliseconds)           AS 'Time (min)',
    max(milliseconds)           AS 'Time (max)',
    round(avg(milliseconds), 2) AS 'Time (avg)'
  FROM
    tracks
    INNER JOIN albums ON albums.albumid = tracks.albumid
  GROUP BY
    tracks.albumid
  ;

