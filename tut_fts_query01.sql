-- use an equal (=) operator in the WHERE clause of the SELECT statement

.trace stdout --profile

SELECT * 
  FROM posts 
  WHERE posts = 'fts5'
  ;

