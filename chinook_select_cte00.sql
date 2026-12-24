
WITH top_tracks AS (
    SELECT
        trackid,
        name
      FROM
        tracks
      ORDER BY
        trackid
      LIMIT 5
  )
SELECT
    *
  FROM top_tracks
  ;

