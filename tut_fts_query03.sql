-- To sort the search results from the most to least
-- relevant, you use the ORDER BY clause as follows:

.trace stdout --profile

SELECT * 
  FROM posts 
  WHERE posts MATCH 'text' 
  ORDER BY rank
  ;

