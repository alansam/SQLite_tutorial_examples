
INSERT INTO
    albums (title, artistid)
  VALUES (
    'Zoopernatural', 0
  )
  ;

SELECT
    *
  FROM
    albums
  WHERE
    title LIKE '%natur%'
  ;

SELECT
    name,
    title
  FROM
    tracks
    INNER JOIN albums USING (albumid)
  WHERE
    title LIKE '%natur%'
  ;

DELETE FROM
    albums
  WHERE
    title LIKE 'Zoop%'
  ;

SELECT
    *
  FROM
    albums
  WHERE
    title LIKE '%natur%'
  ;

