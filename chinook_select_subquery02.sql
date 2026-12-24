
SELECT
    AVG(album.size)
  FROM
    (
      SELECT
          SUM(bytes) size
        FROM
          tracks
        GROUP BY
          albumid
        ) AS album
  ;

