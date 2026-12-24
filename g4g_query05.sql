
.trace stdout --profile

SELECT name, highlight(geeksforgeeks, 2, '<b>', '</b>') courses
  FROM geeksforgeeks
  WHERE geeksforgeeks MATCH 'Python'
  ;

