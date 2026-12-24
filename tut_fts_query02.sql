-- use a tabled-value function syntax. In this way, you
-- use the search term as the first table argument

.trace stdout --profile

SELECT * 
  FROM posts('fts5')
  ;

