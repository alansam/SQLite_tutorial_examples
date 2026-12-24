
.trace stdout --profile

SELECT  name, snippet(geeksforgeeks, 2,'<b>', '</b>',  '',  3) courses
  FROM geeksforgeeks
  WHERE geeksforgeeks MATCH 'Python'
  ;

