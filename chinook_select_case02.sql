
SELECT
  trackid,
    name,
    CASE
      WHEN milliseconds < 60000   THEN 'short'
      WHEN milliseconds > 60000
       AND milliseconds < 300000  THEN 'medium'
      ELSE 'long'
    END category
  FROM
    tracks
  ;

