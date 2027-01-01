
-- import tracks table data
.read tut_table_tracks.sql

-- window function DENSE_RANK
SELECT 'Function DENSE_RANK' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. DENSE_RANK .';

CREATE TABLE DenseRankDemo (
    Val TEXT
  );

INSERT INTO
    DenseRankDemo (Val)
  VALUES
    ('A'),
    ('B'),
    ('C'),
    ('C'),
    ('D'),
    ('D'),
    ('E')
  ;

SELECT
    Val,
    DENSE_RANK () OVER ( 
      ORDER BY Val
    ) ValRank 
  FROM
    DenseRankDemo
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    AlbumId,
    Name,
    Milliseconds,
    DENSE_RANK () OVER ( 
      PARTITION BY AlbumId 
      ORDER BY Milliseconds 
    ) LengthRank
  FROM
    tracks
  LIMIT 50
  ;

