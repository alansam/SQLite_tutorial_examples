-- to change the operator precedence, you use
-- parentheses to group expressions

.trace stdout --profile

SELECT * 
  FROM posts 
  WHERE posts MATCH 'search AND (sqlite OR help)'
  ;

