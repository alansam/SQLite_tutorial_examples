
-- import tracks table data
.read tut_table_tracks.sql

SELECT 'Function IIF' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. IIF .';

SELECT '1 < 2', IIF(1 < 2, 'Yes', 'No' ) Result;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. IIF .';

SELECT 
    Name,
    Milliseconds,
    IIF(Milliseconds <= 300000, 'Short',
        IIF(Milliseconds > 300000 AND Milliseconds <= 600000, 'Medium',
            IIF(Milliseconds > 600000, 'Long','N/A')
        )
  )
  FROM
    tracks
  LIMIT 100
  ;

