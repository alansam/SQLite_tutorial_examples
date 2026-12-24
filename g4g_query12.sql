
.trace stdout --profile

SELECT *
  FROM geeksforgeeks
  WHERE geeksforgeeks MATCH 'Python OR Java*'
  ORDER BY rank
  ;

