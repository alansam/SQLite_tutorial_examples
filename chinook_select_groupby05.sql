
SELECT
    albumid,
    SUM(milliseconds) length,
    SUM(bytes)        size
  FROM
    tracks
  GROUP BY
    albumid
  ;

