
INSERT INTO artists (name)
  VALUES ('Bud Powell')
  ;

SELECT
    ArtistId,
    Name
  FROM
    Artists
  ORDER BY
    ArtistId DESC
  LIMIT 1
  ;

