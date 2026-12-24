
INSERT INTO artists (name)
  VALUES
    ('Buddy Rich'),
    ('Candido'),
    ('Charlie Byrd')
  ;

SELECT
    ArtistId,
    Name
  FROM
    artists
  ORDER BY
    ArtistId DESC
  LIMIT 3
  ;

