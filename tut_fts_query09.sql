-- The statement returns documents that match
-- search and sqlite or help

.trace stdout --profile

SELECT * 
  FROM posts 
  WHERE posts MATCH 'search AND sqlite OR help'
  ;

