
-- import tracks table data
.read tut_table_tracks.sql

-- window function RANK
SELECT 'Function RANK' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. RANK .';

CREATE TABLE RankDemo (
    Val TEXT
  );

INSERT INTO
    RankDemo (Val)
  VALUES
    ('A'),
    ('B'),
    ('C'),
    ('C'),
    ('D'),
    ('D'),
    ('E')
  ;

SELECT * FROM RankDemo;

SELECT
    Val,
    RANK() OVER (
      ORDER BY Val
    ) ValRank
  FROM
    RankDemo
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    Name,
    Milliseconds,
    RANK () OVER ( 
      ORDER BY Milliseconds DESC
    ) LengthRank 
  FROM
    tracks
  LIMIT 50
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    Name,
    Milliseconds,
    AlbumId,
    RANK() OVER  (
      PARTITION BY
        AlbumId
      ORDER BY
        Milliseconds DESC
    ) LengthRank
  FROM
    tracks
  LIMIT 50
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
  *
  FROM
    (
      SELECT
          Name,
          Milliseconds,
          AlbumId,
          RANK() OVER  (
            PARTITION BY
              AlbumId
            ORDER BY
              Milliseconds DESC
          ) LengthRank
        FROM
          tracks
    )
  WHERE
    LengthRank = 2
  LIMIT 50
  ;

