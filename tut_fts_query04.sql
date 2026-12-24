-- The following query returns all documents that
-- match the search term Learn SQLite:

.trace stdout --profile

SELECT * 
  FROM posts 
  WHERE posts MATCH 'learn SQLite'
  ;

