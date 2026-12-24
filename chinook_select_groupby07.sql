
SELECT
    MediaTypeId, 
    GenreId, 
    COUNT(TrackId)
  FROM
    tracks
  GROUP BY
    MediaTypeId, 
    GenreId
  ;

