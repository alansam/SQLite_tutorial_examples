-- clean-up == delete tutorial entries

SELECT 'Before DELETE' as 'Step 1';

SELECT
    ArtistId,
    Name
  FROM
    artists
  ORDER BY
    ArtistId DESC
  LIMIT 10
  ;

SELECT 'DELETE' as 'Step 2';

DELETE FROM
    artists
  WHERE
    ArtistId IN (
      280, 279, 278, 277, 276
    )
  ;

SELECT 'After DELETE' as 'Step 3';


SELECT
    ArtistId,
    Name
  FROM
    artists
  ORDER BY
    ArtistId DESC
  LIMIT 10
  ;

