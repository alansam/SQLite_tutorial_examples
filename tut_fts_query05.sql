-- Prefix searches:
-- search* matches search, searching, searches, etc.

.trace stdout --profile

SELECT * 
  FROM posts
  WHERE posts = 'search*'
  ;

